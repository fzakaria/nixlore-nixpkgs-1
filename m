From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: add installCheckPhase
Date: Sat, 26 Apr 2025 16:52:55 +0000
Message-ID: <402056.rc2061489375@nixpkgs.nixlore.dev>
In-Reply-To: <402056.rc2061483315@nixpkgs.nixlore.dev>
References: <402056@nixpkgs.nixlore.dev> <402056.rc2061483315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402056#discussion_r2061489375
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dprint/plugins/default.nix b/pkgs/by-name/dp/dprint/plugins/default.nix
> @@ -34,6 +35,30 @@ let
> [...]
> +        mkdir "$cacheDir"
> +        export DPRINT_CACHE_DIR="$cacheDir"
> +
> +        # Keep the working directory clean to prevent dprint from picking up unexpected files
> +        tmpDir="$NIX_BUILD_TOP/.tmp"
> +        mkdir "$tmpDir"
> +        cd "$tmpDir"
> +      '';

>add suggestion to batch

I didn't use this feature ever, is it disabled in this case?

![image](https://github.com/user-attachments/assets/614b1317-dc54-4c15-a414-fe42cdf6d824)
