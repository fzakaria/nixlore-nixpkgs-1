From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anyrun: mark darwin unsupported
Date: Wed, 13 Nov 2024 21:51:56 +0000
Message-ID: <355557.rc1841223918@nixpkgs.nixlore.dev>
In-Reply-To: <355557.rc1841017526@nixpkgs.nixlore.dev>
References: <355557@nixpkgs.nixlore.dev> <355557.rc1841017526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355557#discussion_r1841223918
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anyrun/package.nix b/pkgs/by-name/an/anyrun/package.nix
> @@ -73,5 +69,6 @@ rustPlatform.buildRustPackage rec {
>        NotAShelf
>      ];
>      mainProgram = "anyrun";
> +    platforms = lib.platforms.linux; # gtk-layer-shell doesn't support Darwin

It is, you currently can't build on darwin because of that dependency, it won't even build due to the unsupported platform dependency. That's why I wanted to mark darwin as a badPlatform and move gtk-layer-shell to the linux buildInputs.
