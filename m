From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wolfram: rename from mathematica for version >= 14.1.0
Date: Thu, 10 Oct 2024 23:10:45 +0000
Message-ID: <347648.rc1796203051@nixpkgs.nixlore.dev>
In-Reply-To: <347648.patch.78a947962492@nixpkgs.nixlore.dev>
References: <347648@nixpkgs.nixlore.dev> <347648.patch.78a947962492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347648#discussion_r1796203051
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/wolfram/default.nix b/pkgs/applications/science/math/wolfram/default.nix
> @@ -59,13 +59,22 @@ let versions = callPackage ./versions.nix { };
> [...]
> +    basename = if lib.versionAtLeast found-version.version "14.1.0"
> +               then "wolfram"
> +               else "mathematica";
> +  in (basename
> +      + lib.optionalString cudaSupport "-cuda"
> +      + "-${found-version.version}"
> +      + lib.optionalString (lang != "en") "-${lang}");
> +

Smaller diff:

```suggestion
  basename = if lib.versionAtLeast found-version.version "14.1.0"
               then "wolfram"
               else "mathematica";
  name = (basename
          + lib.optionalString cudaSupport "-cuda"
          + "-${found-version.version}"
          + lib.optionalString (lang != "en") "-${lang}");
```
