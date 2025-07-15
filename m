From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfid: 0.2.8 -> 0.2.10
Date: Tue, 15 Jul 2025 15:37:09 +0000
Message-ID: <425378.rc2207869310@nixpkgs.nixlore.dev>
In-Reply-To: <425378.rc2207839923@nixpkgs.nixlore.dev>
References: <425378@nixpkgs.nixlore.dev> <425378.rc2207839923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425378#discussion_r2207869310
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfid/package.nix b/pkgs/by-name/pd/pdfid/package.nix
> @@ -8,12 +8,14 @@
> [...]
> -    url = "https://didierstevens.com/files/software/pdfid_v0_2_8.zip";
> -    hash = "sha256-ZLyhBMF2KMX0c1oCvuSCjEjHTnm2gFhJtasaTD9Q1BI=";
> +    url = "https://didierstevens.com/files/software/pdfid_${
> +      builtins.replaceStrings [ "." ] [ "_" ] version
> +    }.zip";
> +    hash = "sha256-GxQOwIwCVaKEruFO+kxXciOiFcXtBO0vvCwb6683lGU=";
>      stripRoot = false;
>    };

Fixed. Missing `v`.
