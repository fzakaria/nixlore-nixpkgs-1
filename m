From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] sfml: 2.5.1 -> 2.6.1; csfml: 2.5.2 -> 2.6.1
Date: Tue, 21 May 2024 07:57:04 +0000
Message-ID: <312161.rc1607820224@nixpkgs.nixlore.dev>
In-Reply-To: <312161.patch.aac0c39ad098@nixpkgs.nixlore.dev>
References: <312161@nixpkgs.nixlore.dev> <312161.patch.aac0c39ad098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312161#discussion_r1607820224
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cs/csfml/package.nix b/pkgs/by-name/cs/csfml/package.nix
> @@ -1,28 +1,37 @@
> [...]
> +    rev = finalAttrs.version;
> +    hash = "sha256-ECt0ySDpYWF0zuDBSnQzDwUm4Xj4z1+XSC55D6yivac=";
>    };
> +
>    nativeBuildInputs = [ cmake ];
>    buildInputs = [ sfml ];
>    cmakeFlags = [ "-DCMAKE_MODULE_PATH=${sfml}/share/SFML/cmake/Modules/" ];
> +  patches = [ ./pkgconfig.patch ];

Lets split the package between `out` & `dev`
```suggestion

  outputs = [ "out" "dev" ];
```
