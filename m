From: "mabl" <mabl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperhdr: 20.0.0.0 -> 21.0.0.0
Date: Wed, 16 Apr 2025 04:55:20 +0000
Message-ID: <398965.rc2046065135@nixpkgs.nixlore.dev>
In-Reply-To: <398965.patch.d4fd88cf17d3@nixpkgs.nixlore.dev>
References: <398965@nixpkgs.nixlore.dev> <398965.patch.d4fd88cf17d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398965#discussion_r2046065135
X-GitHub-Login: mabl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyperhdr/package.nix b/pkgs/by-name/hy/hyperhdr/package.nix
> @@ -38,8 +42,19 @@ stdenv.mkDerivation rec {
> [...]
> +      url = "https://github.com/awawa-dev/HyperHDR/pull/1140.patch";
> +      hash = "sha256-Fuog++K3qaDeC/HymLPl5RF0yolNFL891EY4f36ILwE=";
> +    })
> +  ];
> +
>    cmakeFlags = [
>      "-DPLATFORM=linux"
> +    "-DUSE_SYSTEM_SDBUS_CPP_LIBS=true"

Should probably be `(cmakeBool "USE_SYSTEM_SDBUS_CPP_LIBS" true)`
