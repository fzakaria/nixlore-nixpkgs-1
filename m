From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvsp: init at 3.41.0
Date: Wed, 06 Nov 2024 17:27:32 +0000
Message-ID: <353536.rc1831448237@nixpkgs.nixlore.dev>
In-Reply-To: <353536.patch.887ab2f09ebd@nixpkgs.nixlore.dev>
References: <353536@nixpkgs.nixlore.dev> <353536.patch.887ab2f09ebd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353536#discussion_r1831448237
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvsp/package.nix b/pkgs/by-name/op/openvsp/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +    pushd build
> +    cmake $src/src/ -DVSP_LIBRARY_PATH=$PWD/../buildlibs -DCMAKE_BUILD_TYPE=Release -DVSP_CPACK_GEN=DEB
> +    popd
> +  '';
> +
> +  buildPhase = ''
> +    pushd build
> +    make -j$cores VERBOSE=1

Why are we running this twice and not using our default buildPhase?
