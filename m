From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscad: fix build
Date: Fri, 27 Dec 2024 08:26:10 +0000
Message-ID: <368477.rc1898355314@nixpkgs.nixlore.dev>
In-Reply-To: <368477.rc1898282229@nixpkgs.nixlore.dev>
References: <368477@nixpkgs.nixlore.dev> <368477.rc1898282229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368477#discussion_r1898355314
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/openscad/default.nix b/pkgs/applications/graphics/openscad/default.nix
> @@ -64,6 +64,11 @@ mkDerivation rec {
>      })
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace src/FileModule.cc \
> +      --replace-fail 'fs::is_regular' 'fs::is_regular_file'

How out-of-date is our OpenSCAD version? It seems upstream fixed this issue in 2022: https://github.com/openscad/openscad/commit/cc51ea0a0dd14075df0f9af09ed4e20cce7fcb4c
