From: "cherrypiejam" <cherrypiejam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typst-full: Typst environment with a full set of Typst packages
Date: Thu, 10 Jul 2025 02:30:17 +0000
Message-ID: <421686.rc2196371736@nixpkgs.nixlore.dev>
In-Reply-To: <421686.patch.e972634fcde1@nixpkgs.nixlore.dev>
References: <421686@nixpkgs.nixlore.dev> <421686.patch.e972634fcde1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421686#discussion_r2196371736
X-GitHub-Login: cherrypiejam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typst-full/package.nix b/pkgs/by-name/ty/typst-full/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +}:
> +
> +let
> +  packageSetVersion = lib.substring 0 7 (
> +    builtins.hashFile "sha256" ../typst/typst-packages-from-universe.toml
> +  );
> +  typstFull = typst.withPackages (p: builtins.attrValues p);
> +  updateTypstFull = writeShellScript "update-typst-full.sh" ''

Alright, fixed. Need to borrow some code from the common updater bc it requires hash to be defined in the nix file where this nix derivation doesn't have its own src/hash defined
