From: "selfuryon" <selfuryon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcl: 0.9.8 -> 0.10.0
Date: Fri, 04 Oct 2024 09:10:44 +0000
Message-ID: <345613.c2393235509@nixpkgs.nixlore.dev>
In-Reply-To: <345613@nixpkgs.nixlore.dev>
References: <345613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345613#issuecomment-2393235509
X-GitHub-Login: selfuryon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @selfuryon @Peefy @momeemt I could build locally no issue on darwin. I will update the comment in a bit with the outputs.
> ### aarch64-darwin
>
> ```
> sysctl kern.version
> kern.version: Darwin Kernel Version 23.6.0: Mon Jul 29 21:14:30 PDT 2024; root:xnu-10063.141.2~1/RELEASE_ARM64_T6030
> 
> ./result/bin/kcl --version
> kcl version v0.10.0
> ```
>
> Just a file to test that binary does something kcl related
>
> ```
> cat pkgs/by-name/kc/hello.k
> hello = "KCL 0.10.0"
> 
> ./result/bin/kcl pkgs/by-name/kc/hello.k
> hello: KCL 0.10.0
> ```
>
> #### compilation
>
> ```
>  git log
> commit 7c0aa0521d0c350b3900eabbaf8a43cdd9ccf414 (HEAD, selfuryon/chore/kcl-update)
> Author: Sergey Yakovlev <selfuryon@pm.me>
> Date:   Tue Oct 1 02:37:16 2024 +0300
> 
>     kcl: 0.9.8 -> 0.10.0
> ...
> 
> export NIXPKGS=/Users/xxxxx/Projects/cloned/nixpkgs
> nix-build $NIXPKGS -A kcl
> ...
> unpacking source archive /nix/store/2wy1ph0zzsapxf3fsl5s6y3cwp2ci3n7-source
> source root is source
> Running phase: patchPhase
> Running phase: updateAutotoolsGnuConfigScriptsPhase
> Running phase: configurePhase
> Running phase: buildPhase
> Building subPackage ./cmd/kcl
> Running phase: checkPhase
> ?       kcl-lang.io/cli/cmd/kcl [no test files]
> Running phase: installPhase
> Running phase: fixupPhase
> checking for references to /private/tmp/nix-build-kcl-0.10.0.drv-0/ in /nix/store/5z0rvlx639in2asmzyxmv6xr59xd7yn2-kcl-0.10.0...
> patching script interpreter paths in /nix/store/5z0rvlx639in2asmzyxmv6xr59xd7yn2-kcl-0.10.0
> /nix/store/5z0rvlx639in2asmzyxmv6xr59xd7yn2-kcl-0.10.0
> 
> > eza -lha --no-user result/bin
> Permissions Size Date Modified Name
> .r-xr-xr-x   71M  1 Jan  1970  .kcl-wrapped
> .r-xr-xr-x  1.4k  1 Jan  1970  kcl
> ```
Thanks!
