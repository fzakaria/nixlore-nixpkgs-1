From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tesseract: ensure fixupPhase is run, e.g. ensuring library codesigning on darwin
Date: Wed, 25 Dec 2024 15:05:43 +0000
Message-ID: <352788.rc1897398735@nixpkgs.nixlore.dev>
In-Reply-To: <352788.patch.c1a3a2f36e35@nixpkgs.nixlore.dev>
References: <352788@nixpkgs.nixlore.dev> <352788.patch.c1a3a2f36e35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352788#discussion_r1897398735
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/tesseract/wrapper.nix b/pkgs/applications/graphics/tesseract/wrapper.nix
> @@ -18,7 +18,9 @@ let
>  
>      nativeBuildInputs = [ makeWrapper ];
>  
> -    buildCommand = ''
> +    phases = [ "buildPhase" "fixupPhase" ];

phases should not be set in packages
