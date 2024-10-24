From: "ShaddyDC" <ShaddyDC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collada2gltf: init at 2.1.5
Date: Thu, 24 Oct 2024 08:52:16 +0000
Message-ID: <272318.rc1814559186@nixpkgs.nixlore.dev>
In-Reply-To: <272318.rc1814417418@nixpkgs.nixlore.dev>
References: <272318@nixpkgs.nixlore.dev> <272318.rc1814417418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272318#discussion_r1814559186
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/collada2gltf/default.nix b/pkgs/tools/misc/collada2gltf/default.nix
> @@ -0,0 +1,43 @@
> +{ fetchFromGitHub
> +, lib
> +, stdenv
> +, cmake
> +, ninja
> +}:
> +stdenv.mkDerivation rec {

I believe that wasn't a thing when this PR was created, but fair enough. Moved it there, rebased on master, and fixed a compilation problem by switching to an older gcc version.
It seems to work again with those changes, a [sample file](https://github.com/assimp/assimp/blob/master/test/models/Collada/COLLADA.dae) converts just fine, and the created glTF file is valid.
