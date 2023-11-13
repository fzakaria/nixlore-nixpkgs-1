From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ouroboros: init at 0.20.1
Date: Mon, 13 Nov 2023 22:46:35 +0000
Message-ID: <267080.rc1391784129@nixpkgs.nixlore.dev>
In-Reply-To: <267080.patch.76652adb6d52@nixpkgs.nixlore.dev>
References: <267080@nixpkgs.nixlore.dev> <267080.patch.76652adb6d52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267080#discussion_r1391784129
X-GitHub-Login: OPNA2608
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

Some of these should be in `nativeBuildInputs` instead, `cmake` and `pkg-config` at the very least seem like strong contenders for it. Please properly separate `buildInputs` from `nativeBuildInputs`.

To enforce proper separation in the derivation, you can set `strictDeps = true`. Aside from that, it will be necessary for i.e. `pkgsCross.aarch64-multiplatform.ouroboros` to work.
