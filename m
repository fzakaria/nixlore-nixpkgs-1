From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_lib.systems.inspect:_isEfi_=E2=86=92_hasEfi_ren?= =?utf-8?q?ame?=
Date: Sat, 28 Oct 2023 14:36:16 +0000
Message-ID: <263711.rc1375263467@nixpkgs.nixlore.dev>
In-Reply-To: <263711.patch.2f76cfe3ee08@nixpkgs.nixlore.dev>
References: <263711@nixpkgs.nixlore.dev> <263711.patch.2f76cfe3ee08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263711#discussion_r1375263467
X-GitHub-Login: alyssais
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

As I said, if we're deprecating, the deprecation warning shouldn't be implemented until _next_ release cycle, because otherwise projects wanting to support both stable and unstable would have to work around the warning.
