From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: use `writableTmpDirAsHomeHook`
Date: Sun, 02 Feb 2025 16:48:42 +0000
Message-ID: <378110.rc1938533021@nixpkgs.nixlore.dev>
In-Reply-To: <378110.rc1938520746@nixpkgs.nixlore.dev>
References: <378110@nixpkgs.nixlore.dev> <378110.rc1938520746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378110#discussion_r1938533021
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apx/package.nix b/pkgs/by-name/ap/apx/package.nix
> @@ -26,6 +27,10 @@ buildGoModule rec {
>      podman
>    ];
>  
> +  nativeCheckInputs = [
> +    writableTmpDirAsHomeHook
> +  ];

Some other hints:

When using the hook in `checkInputs`:

```
❯ nix-build -A apx
this derivation will be built:
  /nix/store/0k3y3vrcbc16ngbsasz9bcggr3y3dkn6-apx-2.4.4.drv
building '/nix/store/0k3y3vrcbc16ngbsasz9bcggr3y3dkn6-apx-2.4.4.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/fp22k5d96cvvicqn516djrr289xf17xi-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Building subPackage .
Building subPackage ./cmd
Building subPackage ./core
Building subPackage ./lang
Building subPackage ./settings
Running phase: checkPhase
Running phase: installPhase
panic: failed to create stacks directory: mkdir /homeless-shelter: permission denied

goroutine 1 [running]:
panic: failed to create stacks directory: mkdir /homeless-shelter: permission denied

goroutine 1 [running]:
github.com/vanilla-os/apx/v2/core.NewStandardApx()
        github.com/vanilla-os/apx/v2/core/apx.go:38 +0x8c
github.com/vanilla-os/apx/v2/core.NewStandardApxmain.main(()
)
                github.com/vanilla-os/apx/v2/core/apx.gogithub.com/vanilla-os/apx/v2/main.go::3827 + +0x8c0x25panic: 

failed to create stacks directory: mkdir /homeless-shelter: permission deniedmain.main
(
)
goroutine       1github.com/vanilla-os/apx/v2/main.go [:running27]:
 +0x25
github.com/vanilla-os/apx/v2/core.NewStandardApx()
        github.com/vanilla-os/apx/v2/core/apx.go:38 +0x8c
main.main()
        github.com/vanilla-os/apx/v2/main.go:27 +0x25
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/5vvh746mis7dvwyb7vpby0p7q7ml2bf9-apx-2.4.4
shrinking /nix/store/5vvh746mis7dvwyb7vpby0p7q7ml2bf9-apx-2.4.4/bin/apx
checking for references to /build/ in /nix/store/5vvh746mis7dvwyb7vpby0p7q7ml2bf9-apx-2.4.4...
gzipping man pages under /nix/store/5vvh746mis7dvwyb7vpby0p7q7ml2bf9-apx-2.4.4/share/man/
patching script interpreter paths in /nix/store/5vvh746mis7dvwyb7vpby0p7q7ml2bf9-apx-2.4.4
stripping (with command strip and flags -S -p) in  /nix/store/5vvh746mis7dvwyb7vpby0p7q7ml2bf9-apx-2.4.4/bin
/nix/store/5vvh746mis7dvwyb7vpby0p7q7ml2bf9-apx-2.4.4
```

When using the hook in `nativeCheckInputs`:

```
❯ nix-build -A apx
/nix/store/d0vw3vlhbns3w7ch0fmzhkw24rxkf5ld-apx-2.4.4
❯
```
