From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flet: fix out of the box experience
Date: Thu, 14 Mar 2024 08:14:02 +0000
Message-ID: <279936.rc1524409877@nixpkgs.nixlore.dev>
In-Reply-To: <279936.rc1523911959@nixpkgs.nixlore.dev>
References: <279936@nixpkgs.nixlore.dev> <279936.rc1523911959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279936#discussion_r1524409877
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

> BTW this download part is conveniently enclosed with `# -----` things

Sounds like even a `postPatch` with `sed -z` would work. In this case I would much rather have a single line patch than a 129 line CMakeLists.txt, which bloats Nixpkgs and might change with every update.
