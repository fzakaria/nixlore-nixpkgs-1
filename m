From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg: add new external libs added in 7.1
Date: Fri, 18 Oct 2024 22:54:41 +0000
Message-ID: <348798.rc1807079112@nixpkgs.nixlore.dev>
In-Reply-To: <348798.patch.15e4102a6a0a@nixpkgs.nixlore.dev>
References: <348798@nixpkgs.nixlore.dev> <348798.patch.15e4102a6a0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348798#discussion_r1807079112
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vv/vvenc/package.nix b/pkgs/by-name/vv/vvenc/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "VVENC_INSTALL_FULLFEATURE_APP" true)
> +    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
> +  ];
> +
> +  outputs = [

fyi: we normally place outputs between version and src
