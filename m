From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flet: fix out of the box experience
Date: Wed, 13 Mar 2024 23:39:37 +0000
Message-ID: <279936.rc1524034455@nixpkgs.nixlore.dev>
In-Reply-To: <279936.rc1523911959@nixpkgs.nixlore.dev>
References: <279936@nixpkgs.nixlore.dev> <279936.rc1523911959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279936#discussion_r1524034455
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

Not sure. The src of that is not pivoted to the root of [1] so it would be harder to maintain a patch this way.

[1] https://github.com/media-kit/media-kit
