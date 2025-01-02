From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nerd-fonts: fix and improve pname, version and license handling
Date: Thu, 02 Jan 2025 13:30:21 +0000
Message-ID: <370225.rc1900880391@nixpkgs.nixlore.dev>
In-Reply-To: <370225.patch.d37ad3d28fae@nixpkgs.nixlore.dev>
References: <370225@nixpkgs.nixlore.dev> <370225.patch.d37ad3d28fae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370225#discussion_r1900880391
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nerd-fonts/default.nix b/pkgs/data/fonts/nerd-fonts/default.nix
> @@ -74,7 +70,15 @@ let
> [...]
> +          (with lib.licenses; [
> +            # > Nerd Fonts source fonts, patched fonts, and folders with explict OFL SIL files
> +            ofl
> +            # > Nerd Fonts original source code files (such as `.sh`, `.py`, `font-patcher` and others)
> +            mit
> +          ])
> +          ++ lib.toList (convertLicense licenseId)
> +        );

Nice!
