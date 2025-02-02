From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: use `writableTmpDirAsHomeHook`
Date: Sun, 02 Feb 2025 16:34:16 +0000
Message-ID: <378110.rc1938530086@nixpkgs.nixlore.dev>
In-Reply-To: <378110.rc1938520746@nixpkgs.nixlore.dev>
References: <378110@nixpkgs.nixlore.dev> <378110.rc1938520746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378110#discussion_r1938530086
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

But how do you explain this?

```
❯ jj new master
Working copy now at: otqlns 0b3ef (empty) (no description set)
Parent commit      : oolrzx 75c85 master* | (empty) owncloud-client: 5.3.1 -> 5.3.2 (#378553)
Added 66 files, modified 470 files, removed 17 files
❯ nix log '.#apx'
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/fp22k5d96cvvicqn516djrr289xf17xi-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage .
Building subPackage ./cmd
Building subPackage ./core
Building subPackage ./lang
Building subPackage ./settings
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
panic: failed to create stacks directory: mkdir /homeless-shelter: permission denied

goroutine 1 [running]:
github.com/vanilla-os/apx/v2/core.NewStandardApx()
        github.com/vanilla-os/apx/v2/core/apx.go:38 +0x8c
main.main()
        github.com/vanilla-os/apx/v2/main.go:27 +0x25
panic: failed to create stacks directory: mkdir /homeless-shelter: permission denied

goroutine 1 [running]:
panic: github.com/vanilla-os/apx/v2/core.NewStandardApx(failed to create stacks directory: mkdir /homeless-shelter: permission denied)

        
github.com/vanilla-os/apx/v2/core/apx.gogoroutine :138 [ +running0x8c]:

main.main(github.com/vanilla-os/apx/v2/core.NewStandardApx()
        github.com/vanilla-os/apx/v2/core/apx.go:38 +)
        github.com/vanilla-os/apx/v2/main.go:27 +0x25
0x8c
main.main()
        github.com/vanilla-os/apx/v2/main.go:27 +0x25
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/d0vw3vlhbns3w7ch0fmzhkw24rxkf5ld-apx-2.4.4
shrinking /nix/store/d0vw3vlhbns3w7ch0fmzhkw24rxkf5ld-apx-2.4.4/bin/apx
checking for references to /build/ in /nix/store/d0vw3vlhbns3w7ch0fmzhkw24rxkf5ld-apx-2.4.4...
gzipping man pages under /nix/store/d0vw3vlhbns3w7ch0fmzhkw24rxkf5ld-apx-2.4.4/share/man/
patching script interpreter paths in /nix/store/d0vw3vlhbns3w7ch0fmzhkw24rxkf5ld-apx-2.4.4
stripping (with command strip and flags -S -p) in  /nix/store/d0vw3vlhbns3w7ch0fmzhkw24rxkf5ld-apx-2.4.4/bin
❯ nix build '.#apx'
❯
```
