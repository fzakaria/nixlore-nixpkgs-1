From: "Richienb" <Richienb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playit: init at 0.15.26
Date: Fri, 17 Jan 2025 05:36:45 +0000
Message-ID: <294103.rc1919583631@nixpkgs.nixlore.dev>
In-Reply-To: <294103.rc1559288878@nixpkgs.nixlore.dev>
References: <294103@nixpkgs.nixlore.dev> <294103.rc1559288878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294103#discussion_r1919583631
X-GitHub-Login: Richienb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/playit/package.nix b/pkgs/by-name/pl/playit/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  cargoHash = "sha256-PMaDU/6Y/t78uJ98qKGc+4WDX18SPN8PwLZqOqYW4yo=";
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.Security
> +  ];
> +
> +  doCheck = false;

Apparently, because `doCheck` required internet access?

https://github.com/pedorich-n/playit-nixos-module/blob/337678d5c5c828c6816c70e2386d3a113766d657/nix/package.nix#L18-L19
