From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raycast: add `archBuild`, refactor `passthru.updateScript`, 1.88.3 -> 1.88.4
Date: Wed, 25 Dec 2024 19:08:09 +0000
Message-ID: <368171.rc1897453199@nixpkgs.nixlore.dev>
In-Reply-To: <368171.patch.625e9b07d80a@nixpkgs.nixlore.dev>
References: <368171@nixpkgs.nixlore.dev> <368171.patch.625e9b07d80a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368171#discussion_r1897453199
X-GitHub-Login: xiaoxiangmoe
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

Why we need `stdenvNoCC.hostPlatform.isDarwin` here? Raycast seems only work in darwin now.
