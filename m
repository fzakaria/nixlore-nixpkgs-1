From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] {nixos/}systemd: enable BTF; enable {nsresourced,mountfsd}
Date: Fri, 30 Jan 2026 01:44:43 +0000
Message-ID: <404864.c3821316070@nixpkgs.nixlore.dev>
In-Reply-To: <404864@nixpkgs.nixlore.dev>
References: <404864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404864#issuecomment-3821316070
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314  We have option

3. Maintain a vmlinux.h subset, against upstream advice, but following [many other projects](https://github.com/search?q=path%3A%2F%5C%2Fvmlinux.h%24%2F&type=code) (Not all search results. Some digging required.)

I still believe this is not practically worse for compat than using the `vmlinux.h` of some random kernel version. It's *gonna* break, and require handling in the user code itself. See: https://github.com/systemd/systemd/pull/40482#issuecomment-3805991278 (Yes this is an "I believe I know better than systemd maintainers, and every distro that followed along with `-Dvmlinux-h-path`" situation)

`${kernel.dev}/vmlinux`-generated `vmlinux.h` is not a magic sauce that's somehow "the safest we can do". It *does* handle minor changes (also mentioned in https://github.com/systemd/systemd/pull/40482#issuecomment-3805501791) like moving fields or adding new fields, but type changes and major structural changes *need* handling in the code using the types, or you would get a kernel-dependent eBPF program, which makes a kernel-dependent systemd/psc/...

One notable example IMHO is *perf* which switched to doing a `vmlinux.h` subset in 2023 (https://github.com/torvalds/linux/commit/a887466562b425bd6183bf75b523c1477c9fd22d) allowing it to be kernel version independent (see also https://github.com/NixOS/nixpkgs/pull/439229). Of course perf being in-tree is itself a quite unique situation...
