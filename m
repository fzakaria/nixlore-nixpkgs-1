From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-meta.nix: Add package warnings
Date: Tue, 25 Nov 2025 18:03:31 +0000
Message-ID: <338267.rc2560943770@nixpkgs.nixlore.dev>
In-Reply-To: <338267.patch.1af96feded78@nixpkgs.nixlore.dev>
References: <338267@nixpkgs.nixlore.dev> <338267.patch.1af96feded78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338267#discussion_r2560943770
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -390,22 +511,24 @@ let
> [...]
> +      }
> +    else {
> +      unfree = hasUnfreeLicense attrs;
> +      nonSource = hasNonSourceProvenance attrs;
> +      broken = isMarkedBroken attrs;
> +      unsupported = hasUnsupportedPlatform attrs;
> +      insecure = isMarkedInsecure attrs;
> +    } // (

This seems wrong, `checkValidity` shouldn't output such attributes
