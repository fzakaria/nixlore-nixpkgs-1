From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fex: init module
Date: Mon, 30 Mar 2026 10:36:13 +0000
Message-ID: <379544.rc3008954233@nixpkgs.nixlore.dev>
In-Reply-To: <379544.patch.d351564da017@nixpkgs.nixlore.dev>
References: <379544@nixpkgs.nixlore.dev> <379544.patch.d351564da017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379544#discussion_r3008954233
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/fex.nix b/nixos/modules/virtualisation/fex.nix
> @@ -0,0 +1,337 @@
> [...]
> +      defaultText = lib.literalExpression ''
> +        [
> +          pkgs.pkgsCross.gnu32
> +          pkgs.pkgsCross.gnu64
> +        ]
> +      '';
> +      example = lib.literalExpression ''
> +        [

Sandbox config adds `cfg.package` but not the `thunks` derivation. `Config.json` references `${thunks}/share/fex-emu/GuestThunks` and `${thunks}/lib/fex-emu/HostThunks`, so those paths need to be in `extra-sandbox-paths` too for `addToNixSandbox` to actually work. 

Compare with how `binfmt.nix` handles `interpreterSandboxPath`
