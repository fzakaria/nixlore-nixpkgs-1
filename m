From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libzip: backport patch for pkgconfig file
Date: Thu, 11 Jan 2024 16:39:17 +0000
Message-ID: <280308.rc1449124602@nixpkgs.nixlore.dev>
In-Reply-To: <280308.patch.ba653c4def9f@nixpkgs.nixlore.dev>
References: <280308@nixpkgs.nixlore.dev> <280308.patch.ba653c4def9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280308#discussion_r1449124602
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libzip/default.nix b/pkgs/development/libraries/libzip/default.nix
> @@ -23,6 +24,14 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-/Wp/dF3j1pz1YD7cnLM9KJDwGY5BUlXQmHoM8Q2CTG8=";
>    };
>  
> +  patches = [
> +    (fetchpatch2 {
> +      name = "Check-for-zstd_TARGET-before-using-it-in-a-regex.patch";
> +      url = "https://github.com/nih-at/libzip/commit/c719428916b4d19e838f873b1a177b126a080d61.patch";
> +      sha256 = "sha256-4ksbXEM8kNvs3wtbIaXLEQNSKaxl0es/sIg0EINaTHE=";

```suggestion
      hash = "sha256-4ksbXEM8kNvs3wtbIaXLEQNSKaxl0es/sIg0EINaTHE=";
```
