From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svt-av1: 2.1.2 -> 2.2.0
Date: Thu, 22 Aug 2024 18:30:59 +0000
Message-ID: <336564.rc1727630009@nixpkgs.nixlore.dev>
In-Reply-To: <336564.patch.17c9dc89607b@nixpkgs.nixlore.dev>
References: <336564@nixpkgs.nixlore.dev> <336564.patch.17c9dc89607b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336564#discussion_r1727630009
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/svt-av1/default.nix b/pkgs/tools/video/svt-av1/default.nix
> @@ -26,7 +26,10 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE=Release"
> +    "-DNATIVE=ON"

This would also breake reproducibility as it sets march to native.
