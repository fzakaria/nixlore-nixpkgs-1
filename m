From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-launcher: init at unstable-2023-12-13
Date: Fri, 05 Jan 2024 17:28:29 +0000
Message-ID: <266716.rc1443154020@nixpkgs.nixlore.dev>
In-Reply-To: <266716.rc1443106264@nixpkgs.nixlore.dev>
References: <266716@nixpkgs.nixlore.dev> <266716.rc1443106264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266716#discussion_r1443154020
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-launcher/package.nix b/pkgs/by-name/co/cosmic-launcher/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    (placeholder "out")
> +    "--set"
> +    "bin-src"
> +    "target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/cosmic-launcher"
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace justfile --replace '#!/usr/bin/env' "#!$(command -v env)"

Special case which should be avoided since impure also, it refuses to be built without this, so yeah it necessary,
