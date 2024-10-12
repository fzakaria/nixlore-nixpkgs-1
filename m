From: "max-niederman" <max-niederman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wolfram: rename from mathematica for version >= 14.1.0
Date: Sat, 12 Oct 2024 21:38:46 +0000
Message-ID: <347648.rc1797780494@nixpkgs.nixlore.dev>
In-Reply-To: <347648.patch.78a947962492@nixpkgs.nixlore.dev>
References: <347648@nixpkgs.nixlore.dev> <347648.patch.78a947962492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347648#discussion_r1797780494
X-GitHub-Login: max-niederman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/wolfram/default.nix b/pkgs/applications/science/math/wolfram/default.nix
> @@ -58,14 +58,23 @@ let versions = callPackage ./versions.nix { };
> [...]
> +  name = (basename
>            + lib.optionalString cudaSupport "-cuda"
>            + "-${found-version.version}"
>            + lib.optionalString (lang != "en") "-${lang}");
> +
>    meta = with lib; {
>      description = "Wolfram Mathematica computational software system";
>      homepage = "http://www.wolfram.com/mathematica/";

As with the `description` attribute, this should probably be changed.
