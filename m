From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hmcl: 3.5.5 -> 3.5.7
Date: Mon, 13 May 2024 11:24:22 +0000
Message-ID: <310403.rc1598309103@nixpkgs.nixlore.dev>
In-Reply-To: <310403.rc1598147008@nixpkgs.nixlore.dev>
References: <310403@nixpkgs.nixlore.dev> <310403.rc1598147008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310403#discussion_r1598309103
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hmcl/default.nix b/pkgs/games/hmcl/default.nix
> @@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    src = fetchurl {
>      url = "https://github.com/huanghongxun/HMCL/releases/download/release-${version}/HMCL-${version}.jar";
> -    hash = "sha256-bXZF38pd8I8cReuDNrZzDj1hp1Crk+P26JNiikUCg4g=";
> +    hash = "sha256-ziqcauetWoFn58kBJ0KnqX5CPNC/Sn7DD/Buxdi977I=";
>    };

Upon further inspection, upstream uses Gradle, which is... [really](https://github.com/NixOS/nixpkgs/blob/075849637086d5e68302705ae44a3d985044938f/pkgs/applications/networking/instant-messengers/signald/default.nix#L41-L84) [notoriously](https://github.com/NixOS/nixpkgs/blob/c8b2579f1fe502a7cff41fbc55e8958f27650287/pkgs/by-name/ar/armitage/package.nix#L49-L66) [difficult](https://github.com/NixOS/nixpkgs/pull/310416) to make reproducible. Fetching prebuilt bytecode might be the only feasible option here.
