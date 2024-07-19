From: "socksy" <socksy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] friction-graphics: init at 1.0.0-rc.3
Date: Fri, 19 Jul 2024 23:33:47 +0000
Message-ID: <322957.rc1685140406@nixpkgs.nixlore.dev>
In-Reply-To: <322957.rc1681760831@nixpkgs.nixlore.dev>
References: <322957@nixpkgs.nixlore.dev> <322957.rc1681760831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322957#discussion_r1685140406
X-GitHub-Login: socksy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/friction-graphics/package.nix b/pkgs/by-name/fr/friction-graphics/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  patchPhase = ''
> +    sed -i 's|''${SKIA_SRC}/bin/gn)|${gn}/bin/gn)|' src/engine/CMakeLists.txt
> +    sed -i 's|fontconfig|${fontconfig.lib}/lib/libfontconfig.so|' src/cmake/friction-common.cmake
> +    grep -rl 'hb' | xargs sed -Ei 's/(["<])(hb.*\.h)/\1harfbuzz\/\2/'
> +  '';
> +  buildPhase = ''
> +    export VERBOSE=1
> +    cmake --build . --config Release

I'm not sure if that's possible, this is what I get when I try to do that:
![2024-07-20-011255_hyprshot](https://github.com/user-attachments/assets/2956fedc-fc41-4c68-8b9d-d55ca834f461)

It's a flag that's [explicitly documented in their README](https://github.com/friction2d/friction?tab=readme-ov-file#build-on-linux) so I assumed it was necessary
