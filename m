From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-launcher: init at unstable-2023-12-13
Date: Fri, 10 Nov 2023 19:30:42 +0000
Message-ID: <266716.rc1389828553@nixpkgs.nixlore.dev>
In-Reply-To: <266716.patch.e16958593a16@nixpkgs.nixlore.dev>
References: <266716@nixpkgs.nixlore.dev> <266716.patch.e16958593a16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266716#discussion_r1389828553
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-launcher/package.nix b/pkgs/by-name/co/cosmic-launcher/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    "prefix"
> +    (placeholder "out")
> +    "--set"
> +    "bin-src"
> +    "target/${rust.lib.toRustTargetSpecShort stdenv.hostPlatform}/release/cosmic-launcher"
> +  ];
> +
> +  RUSTFLAGS = "--cfg tokio_unstable";

It's a bit unusual to set `RUSTFLAGS` like this — is there no corresponding Cargo feature?
