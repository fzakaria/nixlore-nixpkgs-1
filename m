From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-user-dirs: fix darwin builds
Date: Mon, 12 Feb 2024 16:20:17 +0000
Message-ID: <288313.rc1486437840@nixpkgs.nixlore.dev>
In-Reply-To: <288313.patch.28bd8790ade0@nixpkgs.nixlore.dev>
References: <288313@nixpkgs.nixlore.dev> <288313.patch.28bd8790ade0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288313#discussion_r1486437840
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xdg-user-dirs/default.nix b/pkgs/tools/X11/xdg-user-dirs/default.nix
> @@ -9,6 +9,8 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-7G8G10lc26N6cyA5+bXhV4vLKWV2/eDaQO2y9SIg3zw=";
>    };
>  
> +  buildInputs = lib.optionals stdenv.isDarwin [ gettext libiconv ];

I think gettext is nativeBuildInputs
