From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hmcl: refactor
Date: Sat, 05 Jul 2025 02:55:59 +0000
Message-ID: <421777.rc2186462241@nixpkgs.nixlore.dev>
In-Reply-To: <421777.patch.9bd5502f4207@nixpkgs.nixlore.dev>
References: <421777@nixpkgs.nixlore.dev> <421777.patch.9bd5502f4207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421777#discussion_r2186462241
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hm/hmcl/package.nix b/pkgs/by-name/hm/hmcl/package.nix
> @@ -26,24 +26,25 @@
> [...]
> +    # HMCL has built-in keys, such as the Microsoft OAuth secret and the CurseForge API key.
> +    # See https://github.com/HMCL-dev/HMCL/blob/refs/tags/release-3.6.12/.github/workflows/gradle.yml#L26-L28
> +    url = "https://github.com/HMCL-dev/HMCL/releases/download/release-${finalAttrs.version}/HMCL-${finalAttrs.version}.jar";
>      hash = "sha256-ofrG7CVZIODJoHE6owR9P7viBlChamYF5PEpFeeOH4E=";
>    };
>  
> +  icon = fetchurl {
> +    url = "https://github.com/HMCL-dev/HMCL/raw/release-${finalAttrs.version}/HMCL/src/main/resources/assets/img/icon@8x.png";

This should be in working directory as well?
