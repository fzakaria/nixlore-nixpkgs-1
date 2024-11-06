From: "Kek5chen" <Kek5chen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvsp: init at 3.41.0
Date: Wed, 06 Nov 2024 19:11:51 +0000
Message-ID: <353536.rc1831578187@nixpkgs.nixlore.dev>
In-Reply-To: <353536.rc1831448237@nixpkgs.nixlore.dev>
References: <353536@nixpkgs.nixlore.dev> <353536.rc1831448237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353536#discussion_r1831578187
X-GitHub-Login: Kek5chen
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

```
       > configurePhase completed in 1 minutes 11 seconds
       > Running phase: buildPhase
       > no Makefile or custom buildPhase, doing nothing
```

automake really does not like openvsp
