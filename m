From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tesseract: ensure fixupPhase is run, e.g. ensuring library codesigning on darwin
Date: Fri, 27 Dec 2024 13:28:58 +0000
Message-ID: <352788.rc1898512603@nixpkgs.nixlore.dev>
In-Reply-To: <352788.rc1897398735@nixpkgs.nixlore.dev>
References: <352788@nixpkgs.nixlore.dev> <352788.rc1897398735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352788#discussion_r1898512603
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

#368545
