From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] {nixos/}systemd: enable BTF; enable {nsresourced,mountfsd}
Date: Fri, 30 Jan 2026 10:51:54 +0000
Message-ID: <404864.c3823088991@nixpkgs.nixlore.dev>
In-Reply-To: <404864@nixpkgs.nixlore.dev>
References: <404864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404864#issuecomment-3823088991
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having had some random discussions elsewhere, I'm going to the relevant knowledge that I now know about eBPF CO-RE and `vmlinux.h` here, since it's where everything started. Hopefully we can at least get the facts right.

At one point in the past, if you wanted to access kernel-internal data structures, you need to use the kernel development headers. No ABI compat whatsoever. That was pretty bad.

At present, we have things like `__attribute__((preserve_access_index))` and BTF. What this means is that the compiler will insert relocations when you access struct fields. At load time, libbpf can match up the types and the struct fields you access, and automatically fix the offset. This allows for a limited amount of ABI forward and backward compatibility - even if the kernel code changes some structs, if the structs are still there, and the fields you accessed are still there with the same types, libbpf will fix it for you.

However, you still need to declare what types and fields you want to access. `vmlinux.h` is a convenience - within it contains definitions of every single type and type alias in the Linux kernel, each marked `__attribute__((preserve_access_index))` (by default). It can be generated from a compiled kernel binary, often `vmlinux`.

This has two possible advantages

- You don't have to write the `struct` and `typedef` stuff yourself.
- You avoid naming some of the types. For example, if one kernel has a struct member `struct foo thing` and the other has a `struct bar thing`, when you access `thing`, you don't have to mention `foo` or `bar` in your code.

Notably, it is not safer for compatibility than defining the types yourself. The same field access checks are done at load time, since it's based on querying the running kernel BTF.

~~(TODO: What happens to type mismatches? What about types that mismatches only in name? However, even then that doesn't seem to cover much regarding internal ABI breaks.)~~

AFAICT some operations on current eBPF compilers are silently CO-RE incompatible. For example, type sizes are not automatically fixed by CO-RE. Field type mismatches are silently ignored. (Field names are checked, at least, and struct names for fields have to be checked, or there's no way to know which struct a field belongs to.) This means that, for example, if an eBPF program is compiled with a struct field with type `u32`, but the actual runtime type is `u64`, it will silently succeed to load and load 4 bytes instead of 8. After a manual inspection, I don't think Systemd has any such dependencies. If it had any it would also be CO-RE unsafe and may have ABI problems.

Since most of the kernel internal types are not stable ABI, *they will completely break at some point*. Therefore, libbpf provides ways for eBPF C code to query if certain things exist in the kernel. See https://docs.ebpf.io/ebpf-library/libbpf/ebpf/#bpf_core_readh "CO-RE queries". This can be used to match multiple different kernel internal ABIs in the same eBPF code. See https://github.com/loresuso/psc/commit/2ec2889d920953f8fd7ff78c908e3611b2104cb5 for a recently written example, where support for old kernel was added.

CO-RE queries are necessary if you want the same eBPF ELF to work with kernels with incompatible internal ABIs. Externally, you can also load different eBPF ELFs for different kernel versions, but it would require more integration with libbpf. Some things seem to be only possible to handle externally. For example, if a function to be kprobe'd has its name changed, it doesn't seem to be possible to check for the function name inside of eBPF C code. The calling code would need to do error handling while loading the kprobe.

The bottom line though is that if you want compatibility, even if you have `vmlinux.h`, you're going to need the definition of the "other" type in your code, since `vmlinux.h` cannot provide you with multiple versions. Therefore, for compatibility with a wide range of kernel versions, having a single `vmlinux.h` cannot satisfy the needs for compatibility making use of CO-RE queries.

In summary, full `vmlinux.h` seems to only confer convenience benefits and has no actual compatibility benefits over manually defining the types. Using a provided `vmlinux.h` complicates the build but makes writing eBPF code easier, whereas defining types is more work while writing eBPF code. For compatibility where the internal types change, `vmlinux.h` *may* provide a small amount of source compatibility, but ABI compat and more complicated compat needs CO-RE queries, which requires manually defining types.
