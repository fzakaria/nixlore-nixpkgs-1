From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-launcher: init at unstable-2023-12-13
Date: Fri, 05 Jan 2024 16:42:01 +0000
Message-ID: <266716.rc1443106264@nixpkgs.nixlore.dev>
In-Reply-To: <266716.patch.e16958593a16@nixpkgs.nixlore.dev>
References: <266716@nixpkgs.nixlore.dev> <266716.patch.e16958593a16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266716#discussion_r1443106264
X-GitHub-Login: mkg20001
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

Does this need to be patched? /usr/bin/env exists under NixOS aswell (it's a special case)
