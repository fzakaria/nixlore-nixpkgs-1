From: "name-snrl" <name-snrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkgreet: fix cross-compilation
Date: Sun, 27 Oct 2024 09:08:59 +0000
Message-ID: <351481.rc1818017760@nixpkgs.nixlore.dev>
In-Reply-To: <351481.patch.5b5e9be6abe8@nixpkgs.nixlore.dev>
References: <351481@nixpkgs.nixlore.dev> <351481.patch.5b5e9be6abe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351481#discussion_r1818017760
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/greetd/gtkgreet.nix b/pkgs/applications/display-managers/greetd/gtkgreet.nix
> @@ -11,8 +11,12 @@
> [...]
>  , librsvg
>  , scdoc
> +, buildPackages
>  }:
>  
> +let
> +  isCross = stdenv.hostPlatform != stdenv.buildPlatform;
> +in

Is this still needed?
