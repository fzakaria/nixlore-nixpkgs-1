From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ouroboros: init at 0.20.1
Date: Tue, 14 Nov 2023 17:58:58 +0000
Message-ID: <267080.rc1393020990@nixpkgs.nixlore.dev>
In-Reply-To: <267080.rc1391784129@nixpkgs.nixlore.dev>
References: <267080@nixpkgs.nixlore.dev> <267080.rc1391784129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267080#discussion_r1393020990
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ouroboros/default.nix b/pkgs/applications/networking/ouroboros/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    fuse
> +    libgcrypt
> +    openssl
> +    pkg-config
> +    protobuf
> +    protobufc
> +    systemd
> +  ];

I've separated what I can, but unfortunately the package itself doesn't make a good distinction here, requiring (the same?) `protoc-c` apparently both at build time and at runtime.  Consequently some patching may be required for cross-compilation.
