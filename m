From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.rtl8852bu: unstable-2024-05-25 -> unstable-2025-05-18; unbreak
Date: Tue, 10 Jun 2025 23:27:14 +0000
Message-ID: <410551.rc2138917367@nixpkgs.nixlore.dev>
In-Reply-To: <410551.rc2135053202@nixpkgs.nixlore.dev>
References: <410551@nixpkgs.nixlore.dev> <410551.rc2135053202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410551#discussion_r2138917367
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl8852bu/default.nix b/pkgs/os-specific/linux/rtl8852bu/default.nix
> @@ -7,15 +7,15 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "morrownr";
> -    repo = pname;
> -    rev = "1acc7aa085bffec21a91fdc9e293378e06bf25e7";
> -    hash = "sha256-22vzAdzzM5YnfU8kRWSK3HXxw6BA4FOWXLdWEb7T5IE=";
> +    repo = "rtl8852bu-20240418";
> +    rev = "42de963695ffc7929a4905aed5c5d7da7c1c2715";
> +    hash = "sha256-BvOw9MU4eibeMJEOkifKFatCUNGdujNUZav+4D9bYKY=";

> changing the version is actually part of what unbreaks the module

Alright, but in that case the most significant change should be the version udpate, not the fact that the module was unbroken, right?

For me this makes more sense:

- `linuxPackages.rtl8852bu: unstable-2024-05-25 -> unstable-2025-05-18; unbreak`
- `linuxPackages.rtl8852bu: use finalAttrs; remove with lib`

Following your principle, this should both be buildable for each commit (assuming the commit order above is preserved), and is clear to what the changes are, exactly.
