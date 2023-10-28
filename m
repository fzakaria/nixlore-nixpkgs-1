From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_lib.systems.inspect:_isEfi_=E2=86=92_hasEfi_ren?= =?utf-8?q?ame?=
Date: Sat, 28 Oct 2023 15:14:16 +0000
Message-ID: <263711.rc1375269090@nixpkgs.nixlore.dev>
In-Reply-To: <263711.rc1375263467@nixpkgs.nixlore.dev>
References: <263711@nixpkgs.nixlore.dev> <263711.rc1375263467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263711#discussion_r1375269090
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
> @@ -91,13 +91,18 @@ rec {
> [...]
>        { cpu = { family = "arm"; version = "7"; }; }
>        { cpu = { family = "arm"; version = "8"; }; }
>        { cpu = { family = "riscv"; }; }
>        { cpu = { family = "x86"; }; }
>      ];
> +
> +    # This name will soon be used for detection of the UEFI target itself.
> +    isEfi = lib.warn "Use `platform.hasEfi` instead to detect potential EFI firmware support. `platform.isEfi` will mean 'is this an UEFI platform' in Nixpkgs 24.05." hasEfi;

Apologies, right
