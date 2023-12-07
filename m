From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: enable debug info
Date: Thu, 07 Dec 2023 22:27:27 +0000
Message-ID: <272009.c1846205807@nixpkgs.nixlore.dev>
In-Reply-To: <272009@nixpkgs.nixlore.dev>
References: <272009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272009#issuecomment-1846205807
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this change broke 32-bit build of `systemd` on` staging`:

```
$  nix build --no-link -f. pkgsi686Linux.systemd -L
...
systemd> Error: failed to link 'src/core/bpf/restrict_fs/restrict-fs.bpf.unstripped.o': Invalid argument (22)
```

The failure happens because `separateDebugInfo` has an effect of passing `-ggdb -Wa,--compress-debug-sections`. both `gcc` (systemd's executables) and `clang -target bpf` (BTF programs) are built against these flags.

And `bpftool` rejects created debug sections due to alignment mismatch (probably between compressed and uncompressed alignments data?).

I rpoposed a tiny patch to improve error message around `bpftool` as https://lore.kernel.org/bpf/20231207180919.2379718-1-slyich@gmail.com/

I'm not sure where the exact bug is. I would say we should never pass `-Wa,--compress-debug-sections` to `clang -target bpf` until `bpftool` support around it is sorted.
