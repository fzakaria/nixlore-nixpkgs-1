From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raycast: add `archBuild`, refactor `passthru.updateScript`, 1.88.3 -> 1.88.4
Date: Wed, 25 Dec 2024 19:13:17 +0000
Message-ID: <368171.rc1897454352@nixpkgs.nixlore.dev>
In-Reply-To: <368171.rc1897453199@nixpkgs.nixlore.dev>
References: <368171@nixpkgs.nixlore.dev> <368171.rc1897453199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368171#discussion_r1897454352
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raycast/package.nix b/pkgs/by-name/ra/raycast/package.nix
> @@ -3,20 +3,29 @@
> [...]
> +    x86_64 = "sha256-l61AVKx+aYmgnVK8d+by2pKiu1cIAueLipRjOzCvib4=";
> +  };
> +in
>  stdenvNoCC.mkDerivation (finalAttrs: {
>    pname = "raycast";
> -  version = "1.88.3";
> +  version = "1.88.4";
> +  isArm = stdenvNoCC.hostPlatform.isDarwin || stdenvNoCC.hostPlatform.isAarch64;

The idea is that even if `meta.platforms` isn't respected *(e.g someone's using `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1`)*, `isArm` would still use the "correct" boolean
