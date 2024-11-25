From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk: switch to new sdk pattern on darwin
Date: Mon, 25 Nov 2024 07:13:58 +0000
Message-ID: <358790.rc1855954407@nixpkgs.nixlore.dev>
In-Reply-To: <358790.patch.71fbdd81909d@nixpkgs.nixlore.dev>
References: <358790@nixpkgs.nixlore.dev> <358790.patch.71fbdd81909d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358790#discussion_r1855954407
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
> @@ -94,7 +78,6 @@ in stdenv.mkDerivation {
>    ] ++ optionals enableQt [
>      "-DVTK_GROUP_ENABLE_Qt:STRING=YES"
>    ]
> -    ++ optionals stdenv.hostPlatform.isDarwin [ "-DOPENGL_INCLUDE_DIR=${OpenGL}/Library/Frameworks" ]

Does the build still find the OpenGL framework successfully? (If so, then this is fine.)
