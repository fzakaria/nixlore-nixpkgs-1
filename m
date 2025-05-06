From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] odoo, odoo16, 17: unbreak and update; odoo15: drop
Date: Tue, 06 May 2025 08:43:12 +0000
Message-ID: <404582.rc2075007424@nixpkgs.nixlore.dev>
In-Reply-To: <404582.patch.94edfb41faf8@nixpkgs.nixlore.dev>
References: <404582@nixpkgs.nixlore.dev> <404582.patch.94edfb41faf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404582#discussion_r2075007424
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/od/odoo17/package.nix b/pkgs/by-name/od/odoo17/package.nix
> @@ -37,8 +38,14 @@ python.pkgs.buildPythonApplication rec {
> [...]
>      url = "https://nightly.odoo.com/${odoo_version}/nightly/src/odoo_${version}.zip";
>      name = "odoo-${version}";
> -    hash = "sha256-s4Fvzjwl2oM0V9G1WQdSoqo7kE7b8tJdluk9f7A06e8="; # odoo
> +    hash = "sha256-V15Oe3AOBJ1agt5WmpFZnC7EkyoKyxTH8Iqdf2/9aec="; # odoo
>    };
> +  patches = [
> +    (fetchpatch2 {
> +      url = "https://github.com/odoo/odoo/commit/ade3200e8138a9c28eb9b294a4efd2753a8e5591.patch?full_index=1";

18.0 patch applies cleanly to 17.0, we need python311 (for fixing sphinx error) thus we need it.
