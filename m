From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harfbuzz: add mingw32 support
Date: Thu, 21 Dec 2023 00:58:38 +0000
Message-ID: <273663.rc1433322347@nixpkgs.nixlore.dev>
In-Reply-To: <273663.patch.67024cb668e2@nixpkgs.nixlore.dev>
References: <273663@nixpkgs.nixlore.dev> <273663.patch.67024cb668e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273663#discussion_r1433322347
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/harfbuzz/default.nix b/pkgs/development/libraries/harfbuzz/default.nix
> @@ -19,18 +19,19 @@
>  , CoreText
>  , withCoreText ? false
>  , withIcu ? false # recommended by upstream as default, but most don't needed and it's big
> -, withGraphite2 ? true # it is small and major distros do include it
> +, withGraphite2 ? if stdenv.hostPlatform.isMinGW then false else true # it is small and major distros do include it

```suggestion
, withGraphite2 ? lib.meta.availableOn stdenv.hostPlatform graphite2 # it is small and major distros do include it
```
I think this would be a lot cleaner. We maybe need to adjust the meta.platforms of graphite though. Or am I assuming wrong that this is not a problem of graphite2 but in harbuzz itself?
