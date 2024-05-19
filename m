From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/binfmt: Add support for using statically-linked QEMU (continuation of #160802)
Date: Sun, 19 May 2024 16:16:10 +0000
Message-ID: <300070.rc1606062412@nixpkgs.nixlore.dev>
In-Reply-To: <300070.patch.2a913d61adb4@nixpkgs.nixlore.dev>
References: <300070@nixpkgs.nixlore.dev> <300070.patch.2a913d61adb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300070#discussion_r1606062412
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/binfmt.nix b/nixos/modules/system/boot/binfmt.nix
> @@ -277,39 +278,67 @@ in {
> [...]
>        extra-platforms = cfg.emulatedSystems ++ lib.optional pkgs.stdenv.hostPlatform.isx86_64 "i686-linux";
>        extra-sandbox-paths = let
>          ruleFor = system: cfg.registrations.${system};
>          hasWrappedRule = lib.any (system: (ruleFor system).wrapInterpreterInShell) cfg.emulatedSystems;
> -      in [ "/run/binfmt" ]
> +        hasNonFixedRule = lib.any (system: !(ruleFor system).fixBinary) cfg.emulatedSystems;
> +      in [ ]
> +        ++ lib.optional hasNonFixedRule "/run/binfmt"

```suggestion
      in lib.optional hasNonFixedRule "/run/binfmt"
```
