From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xorg.*: update to latest version
Date: Sat, 17 Feb 2024 09:45:41 +0000
Message-ID: <288075.rc1493288566@nixpkgs.nixlore.dev>
In-Reply-To: <288075.patch.d8d6198b7139@nixpkgs.nixlore.dev>
References: <288075@nixpkgs.nixlore.dev> <288075.patch.d8d6198b7139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288075#discussion_r1493288566
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
> @@ -1756,19 +1756,18 @@ self: with self; {
> [...]
> +      sha256 = "1ab2qbksf15jrpzd6x9ncri64d2bnhlw7aajdws58lj9gljv0qal";
>      };
>      hardeningDisable = [ "bindnow" "relro" ];
>      strictDeps = true;
>      nativeBuildInputs = [ pkg-config ];
> -    buildInputs = [ hwdata zlib ];
> -    configureFlags = [ "--with-pciids-path=${hwdata}/share/hwdata" ];
> +    buildInputs = [ ];

This is suspicious.  Cross-ref: https://github.com/NixOS/nixpkgs/pull/221885/files
