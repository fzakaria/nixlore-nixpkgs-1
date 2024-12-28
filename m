From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raycast: add `archBuild`, refactor `passthru.updateScript`, 1.88.3 -> 1.88.4
Date: Sat, 28 Dec 2024 00:36:51 +0000
Message-ID: <368171.rc1898765217@nixpkgs.nixlore.dev>
In-Reply-To: <368171.patch.625e9b07d80a@nixpkgs.nixlore.dev>
References: <368171@nixpkgs.nixlore.dev> <368171.patch.625e9b07d80a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368171#discussion_r1898765217
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raycast/package.nix b/pkgs/by-name/ra/raycast/package.nix
> @@ -3,20 +3,29 @@
> [...]
> +  };
> +in
>  stdenvNoCC.mkDerivation (finalAttrs: {
>    pname = "raycast";
> -  version = "1.88.3";
> +  version = "1.88.4";
> +  isArm = stdenvNoCC.hostPlatform.isDarwin || stdenvNoCC.hostPlatform.isAarch64;
> +  archBuild = if finalAttrs.isArm then "arm" else "x86_64";

`isArm` and `archBuild` are not arguments of `mkDerivation`

IMO it'd be better to put them above in the let-in binding or do smth similar to this:
https://github.com/NixOS/nixpkgs/blob/c9f456aaad5888b0e7745f0bbe91ab1b73fb838f/pkgs/by-name/os/osu-lazer-bin/package.nix#L15-L32
