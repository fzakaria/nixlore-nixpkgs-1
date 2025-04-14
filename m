From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-cmake: init at 4_4.1.1
Date: Mon, 14 Apr 2025 02:03:25 +0000
Message-ID: <397794.rc2041301176@nixpkgs.nixlore.dev>
In-Reply-To: <397794.rc2041196528@nixpkgs.nixlore.dev>
References: <397794@nixpkgs.nixlore.dev> <397794.rc2041196528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397794#discussion_r2041301176
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-cmake/package.nix b/pkgs/by-name/gz/gz-cmake/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ruby,
> +  doxygen,
> +  graphviz,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "gz-cmake";
> +  version = "4_4.1.1";

it does seem to me like the 4_4 is repetition, the version should be "4.1.1" and the tag can be `gz-cmake${lib.versions.major finalAttrs.version}_${finalAttrs.version}`
