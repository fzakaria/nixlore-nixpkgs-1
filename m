From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.materialyoucolor: init at 2.0.9
Date: Mon, 08 Jul 2024 21:37:57 +0000
Message-ID: <318929.rc1669362110@nixpkgs.nixlore.dev>
In-Reply-To: <318929.patch.4b19fe2265e5@nixpkgs.nixlore.dev>
References: <318929@nixpkgs.nixlore.dev> <318929.patch.4b19fe2265e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318929#discussion_r1669362110
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/materialyoucolor/default.nix b/pkgs/development/python-modules/materialyoucolor/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +}:
> +
> +let
> +  test-image = fetchurl {
> +    name = "test-image.jpg";
> +    url = "https://unsplash.com/photos/u9tAl8WR3DI/download";
> +    hash = "sha256-shGNdgOOydgGBtl/JCbTJ0AYgl+2xWvCgHBL+bEoTaE=";
> +  };

Is this test image free? If not, I would take it out of `checkPhase` and probably put it in `passthru.tests` independent of the derivation.
