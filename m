From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feather: fix trezor support
Date: Sat, 20 Apr 2024 12:08:02 +0000
Message-ID: <305352.rc1573264009@nixpkgs.nixlore.dev>
In-Reply-To: <305352.patch.45f06b5037f2@nixpkgs.nixlore.dev>
References: <305352@nixpkgs.nixlore.dev> <305352.patch.45f06b5037f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305352#discussion_r1573264009
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feather/package.nix b/pkgs/by-name/fe/feather/package.nix
> @@ -45,6 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
>      libusb1
>      openssl
>      protobuf
> +    python3

From what I can see `python3` is executed during the build process and it is not needed at runtime. It should go into `nativeBuildInputs`.
