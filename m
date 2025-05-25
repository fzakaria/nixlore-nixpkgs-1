From: "Yeshey" <Yeshey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] floorp: build with private components, adjust license
Date: Sun, 25 May 2025 16:39:21 +0000
Message-ID: <311924.c2907933318@nixpkgs.nixlore.dev>
In-Reply-To: <311924@nixpkgs.nixlore.dev>
References: <311924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311924#issuecomment-2907933318
X-GitHub-Login: Yeshey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>In the meantime, if someone stumbles across this wanting workspaces in their Floorp, and also doesn't mind to compile the entire thing from scratch for every update, you can add this in your nix config instead of pkgs.floorp:

just a note that the snippet doesn't seem to be working anymore, at least for me in x86
```sh
error: builder for '/nix/store/fsqn5c2ibk1gb5lakwrprwk3gvk348zw-floorp-unwrapped-11.26.2.drv' failed with exit code 1;
       last 25 log lines:
       > WARNING: The directory '/homeless-shelter/.cache/pip' or its parent directory is not owned or is not writable by the current user. The cache has been disabled. Check the permissions and owner of that directory. If executing pip with sudo, you should use sudo's -H flag.
       >  0:02.30(B Using Python 3.12.10 from /build/mozbuild/srcdirs/source-9e3e83241977/_virtualenvs/build/bin/python(B(B
       >  0:02.30(B checking for vcs source checkout... no(B(B
       >  0:02.33(B checking for a shell... /nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash(B(B
       >  0:02.34(B checking for host system type... x86_64-unknown-linux-gnu(B(B
       >  0:02.35(B checking for target system type... x86_64-unknown-linux-gnu(B(B
       >  0:02.64(B checking whether cross compiling... no(B(B
       >  0:02.73(B checking for the target C compiler... /nix/store/sfpkw15pigyls55nhprw4qk7bdaxb59x-clang-wrapper-19.1.7/bin/clang(B(B
       >  0:02.73(B checking for ccache... not found(B(B
       >  0:02.84(B checking whether the target C compiler can be used... yes(B(B
       >  0:02.84(B checking for the target C++ compiler... /nix/store/sfpkw15pigyls55nhprw4qk7bdaxb59x-clang-wrapper-19.1.7/bin/clang++(B(B
       >  0:02.92(B checking whether the target C++ compiler can be used... yes(B(B
       >  0:02.98(B checking for unwind.h... yes(B(B
       >  0:03.06(B checking for target linker... lld(B(B
       >  0:03.29(B checking for _Unwind_Backtrace... yes(B(B
       >  0:03.31(B Traceback (most recent call last):(B(B
       >  0:03.31(B   File "/build/source/configure.py", line 351, in <module>(B(B
       >  0:03.31(B     sys.exit(main(sys.argv))(B(B
       >  0:03.31(B              ^^^^^^^^^^^^^^(B(B
       >  0:03.31(B   File "/build/source/configure.py", line 141, in main(B(B
       >  0:03.31(B     sandbox.run()(B(B
       >  0:03.31(B   File "/build/source/python/mozbuild/mozbuild/configure/__init__.py", line 569, in run(B(B
       >  0:03.31(B     raise InvalidOptionError(msg)(B(B
       >  0:03.31(B mozbuild.configure.options.InvalidOptionError: Unknown option: --enable-private-components(B(B
       > *** Fix above errors and then restart with "./mach build"
       For full logs, run:
         nix log /nix/store/fsqn5c2ibk1gb5lakwrprwk3gvk348zw-floorp-unwrapped-11.26.2.drv
error: 1 dependencies of derivation '/nix/store/qwz1wwnh063qjl5yr4f1w816xb4g2wr9-floorp-11.26.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kay8gb2b733yldy5wm6lcnl3iwiwr6ya-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/m8iah025i0p3617i69108l7b9cbwwsxz-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8di283frwdzw5h67in125arffbhw23pj-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jv0c5bj9lg01cqbv165077m22ladkr9i-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/d9ihw32qvfrs0baljf414ymq9pil0fkb-nixos-system-nixos-hyrulecastle-25.05.20250522.55d1f92.drv' failed to build
```
