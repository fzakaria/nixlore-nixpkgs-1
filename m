From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hare: embed paths for cross-compilation toolchains
Date: Mon, 18 Dec 2023 01:38:32 +0000
Message-ID: <274565.rc1429366633@nixpkgs.nixlore.dev>
In-Reply-To: <274565.patch.3ff0cd726331@nixpkgs.nixlore.dev>
References: <274565@nixpkgs.nixlore.dev> <274565.patch.3ff0cd726331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274565#discussion_r1429366633
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hare/package.nix b/pkgs/by-name/ha/hare/package.nix
> @@ -37,7 +71,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  ] ++ lib.lists.optional enableCrossCompilation
> +    # Set paths for cross-compilation toolchains
> +    (substituteAll {
> +      src = ./002-cross-compilation.patch;
> +      inherit (tools.x86_64) x86_64_ld x86_64_as x86_64_cc;
> +      inherit (tools.aarch64) aarch64_ld aarch64_as aarch64_cc;
> +      inherit (tools.riscv64) riscv64_ld riscv64_as riscv64_cc;
> +    });

feels odd to be patching a source file named `example`. i notice we rename this to `config.mk` later anyway:
```nix
preConfigure = ''
  ln -s config.example.mk config.mk
'';
```

maybe just include the "patched" config.mk in nixpkgs, and add it (after substituteAll) to `srcs`? or just change the source of this `ln` to be the substituted `config.mk`.
