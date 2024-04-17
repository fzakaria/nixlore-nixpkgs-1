From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] meshlab: 2022.02 -> 2023.12
Date: Wed, 17 Apr 2024 09:06:33 +0000
Message-ID: <299049.rc1568491518@nixpkgs.nixlore.dev>
In-Reply-To: <299049.patch.e71d969ca7d0@nixpkgs.nixlore.dev>
References: <299049@nixpkgs.nixlore.dev> <299049.patch.e71d969ca7d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299049#discussion_r1568491518
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/structuresynth/default.nix b/pkgs/development/libraries/structuresynth/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace-warn STATIC SHARED \
> +      --replace-warn '"'$'{CMAKE_CURRENT_LIST_DIR}"' \
> +      '$<BUILD_INTERFACE:''${CMAKE_CURRENT_LIST_DIR}> $<INSTALL_INTERFACE:''${CMAKE_INSTALL_INCLUDEDIR}>'
> +    echo "install(TARGETS structure-synth)" >> CMakeLists.txt
> +    echo 'install(FILES ''${HEADERS} TYPE INCLUDE)' >> CMakeLists.txt

Not a blocker for merging but please open a PR upstream. It would also be nice to generate a `*Config.cmake` file
