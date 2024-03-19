From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flet: fix out of the box experience
Date: Tue, 19 Mar 2024 18:18:41 +0000
Message-ID: <279936.rc1530873587@nixpkgs.nixlore.dev>
In-Reply-To: <279936.rc1523911959@nixpkgs.nixlore.dev>
References: <279936@nixpkgs.nixlore.dev> <279936.rc1523911959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279936#discussion_r1530873587
X-GitHub-Login: lucasew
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

I did with awk. Much simpler and awk is already in the stdenv so no extra deps.
