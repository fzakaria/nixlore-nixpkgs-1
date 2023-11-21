From: "brotherdust" <brotherdust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Netdata: eBPF Support Hard-Coded to be Disabled?
Date: Tue, 21 Nov 2023 22:19:38 +0000
Message-ID: <269059.c1821792444@nixpkgs.nixlore.dev>
In-Reply-To: <269059@nixpkgs.nixlore.dev>
References: <269059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269059#issuecomment-1821792444
X-GitHub-Login: brotherdust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From the [git blame](https://github.com/NixOS/nixpkgs/commit/e6df811980c529f2ee5239a848f01709851c0a08):
> 
> > - libbpf support was disabled as a result of a configure-time file existence
> 
> check. This check errored during cross compilation. Prevent the check from
> 
> running during cross compilation by explicitly disabling libbpf support.
> 
> 
> 
> libbpf support detection appears to be broken in the nix sandbox and it was explicitly disabled because the way it detects support causes a failure in cross-compilation - https://github.com/NixOS/nixpkgs/pull/171670#issuecomment-1121991227
> 
> 
> 
> Sounds like if you can make it work and ensure `pkgsCross.aarch64-multiplatform.netdata` or equivalent also builds you're free to try and fix it.
> 
> 
> 
> EDIT: looks like as of #186554 netdata cross-compilation is broken regardless of ebpf. You could perhaps keep in the flag for cross-compilation for future reference.
> 
> ```
> 
> ++ optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
> 
>     "--disable-ebpf"
> 
> ]
> 
> ```
> 
> 
> 
> EDIT2: seems like the issue with cross-compilation should be resolved by upstream: https://github.com/netdata/netdata/issues/14185

Thank you for pointing that out!

If the issue cannot be resolved by the referenced issue, is it permissible to exclude a package from cross-compile and require that it be built native? Or is that just making more problems?
