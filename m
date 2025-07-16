From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Enable Virtualbox guest additions for AARCH64
Date: Wed, 16 Jul 2025 05:01:54 +0000
Message-ID: <420556.rc2209225154@nixpkgs.nixlore.dev>
In-Reply-To: <420556.patch.081fb2099338@nixpkgs.nixlore.dev>
References: <420556@nixpkgs.nixlore.dev> <420556.patch.081fb2099338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420556#discussion_r2209225154
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/builder.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/builder.nix
> @@ -142,7 +147,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      sed -e 's@PKG_CONFIG_PATH=.*@PKG_CONFIG_PATH=${glib.dev}/lib/pkgconfig @' \
>        -i AutoConfig.kmk
> -    sed -e 's@arch/x86/@@' \
> +    sed -e 's@arch/${if stdenv.hostPlatform.isAarch64 then "arm64" else "x86"}/@@' \

Why is this change required? What line in Config.kmk does it change?
