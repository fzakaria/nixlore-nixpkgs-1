From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wolfram: rename from mathematica for version >= 14.1.0
Date: Fri, 11 Oct 2024 05:41:40 +0000
Message-ID: <347648.rc1796448700@nixpkgs.nixlore.dev>
In-Reply-To: <347648.rc1796201959@nixpkgs.nixlore.dev>
References: <347648@nixpkgs.nixlore.dev> <347648.rc1796201959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347648#discussion_r1796448700
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/wolfram/default.nix b/pkgs/applications/science/math/wolfram/default.nix
> @@ -59,13 +59,22 @@ let versions = callPackage ./versions.nix { };
> [...]
> +               else "mathematica";
> +  in (basename
> +      + lib.optionalString cudaSupport "-cuda"
> +      + "-${found-version.version}"
> +      + lib.optionalString (lang != "en") "-${lang}");
> +
>    meta = with lib; {
>      description = "Wolfram Mathematica computational software system";

There are potentially more things to clear up - but only after we have figured out the direction.
