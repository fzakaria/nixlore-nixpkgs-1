From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flet: fix out of the box experience
Date: Wed, 13 Mar 2024 21:02:51 +0000
Message-ID: <279936.rc1523911959@nixpkgs.nixlore.dev>
In-Reply-To: <279936.patch.777edcba88b9@nixpkgs.nixlore.dev>
References: <279936@nixpkgs.nixlore.dev> <279936.patch.777edcba88b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279936#discussion_r1523911959
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/package-source-builders/media_kit_libs_linux/default.nix b/pkgs/development/compilers/dart/package-source-builders/media_kit_libs_linux/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  doBuild = false;
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p "$out"
> +    cp -r '${src}'/* "$out"
> +    chmod -R 777 $out/linux/CMakeLists.txt
> +    cp ${./CMakeLists.txt} $out/linux/CMakeLists.txt

Could this be made into a patch with [bracket comments](https://cmake.org/cmake/help/latest/manual/cmake-language.7.html#bracket-comment)? Or is the diff too big?
