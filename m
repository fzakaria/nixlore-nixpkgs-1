From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harfbuzz: add mingw32 support
Date: Thu, 04 Jan 2024 18:35:10 +0000
Message-ID: <273663.rc1442121945@nixpkgs.nixlore.dev>
In-Reply-To: <273663.patch.67024cb668e2@nixpkgs.nixlore.dev>
References: <273663@nixpkgs.nixlore.dev> <273663.patch.67024cb668e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273663#discussion_r1442121945
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/harfbuzz/default.nix b/pkgs/development/libraries/harfbuzz/default.nix
> @@ -18,13 +18,14 @@
>  , ApplicationServices
>  , CoreText
>  , withCoreText ? false
> -, withIcu ? false # recommended by upstream as default, but most don't needed and it's big
> -, withGraphite2 ? true # it is small and major distros do include it
> +, withIcu ? if stdenv.hostPlatform.isMinGW then true else false
> +, withGlib ? lib.meta.availableOn stdenv.hostPlatform glib
> +, withGraphite2 ? lib.meta.availableOn stdenv.hostPlatform graphite2

```suggestion
, withGraphite2 ? lib.meta.availableOn stdenv.hostPlatform graphite2 # it is small and major distros do include it
```
