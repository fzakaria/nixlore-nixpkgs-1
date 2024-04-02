From: "eopb" <eopb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-information: init at 0.4.2
Date: Tue, 02 Apr 2024 07:24:30 +0000
Message-ID: <300703.rc1547284866@nixpkgs.nixlore.dev>
In-Reply-To: <300703.rc1547113267@nixpkgs.nixlore.dev>
References: <300703@nixpkgs.nixlore.dev> <300703.rc1547113267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300703#discussion_r1547284866
X-GitHub-Login: eopb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-information/package.nix b/pkgs/by-name/ca/cargo-information/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    openssl
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.Security
> +  ];
> +

Thank you https://github.com/NixOS/nixpkgs/compare/62be6e81405cfd2dd47caf7074f297995b20618c..0feae8bf3ccc1945d85f6a7d688242161ed6fd7a

I managed to reproduce this by creating a pure shell with no packages and running the binary there. Do you know if there's also an easier way to do it, perhaps a flag I can pass to `nix run .#cargo-information`?
