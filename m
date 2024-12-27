From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscad: fix build
Date: Fri, 27 Dec 2024 08:31:54 +0000
Message-ID: <368477.rc1898358229@nixpkgs.nixlore.dev>
In-Reply-To: <368477.rc1898282229@nixpkgs.nixlore.dev>
References: <368477@nixpkgs.nixlore.dev> <368477.rc1898282229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368477#discussion_r1898358229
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

> this seems like it might cause an issue if the file Is changed to use fs::is_regular_file

Yes, but (1) it'll still cause a build time failure and (2) upstream already fixed this so on the next update using --replace-fail will fail at build time (good) unlike sed (bad).
