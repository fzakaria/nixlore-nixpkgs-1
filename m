From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Wed, 27 Aug 2025 07:08:53 +0000
Message-ID: <413255.rc2303073687@nixpkgs.nixlore.dev>
In-Reply-To: <413255.rc2298830944@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev> <413255.rc2298830944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#discussion_r2303073687
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -69,6 +169,21 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
> [...]
> +    libdrm.dev
> +    libGL.dev
> +    wayland.dev
> +    xorg.libX11.dev
> +    xorg.libxcb.dev
> +    xorg.libXrandr.dev
> +    xorg.libXrender.dev
> +    xorg.xorgproto

Re-reading your other comment, I think there was a slight misunderstanding here: This indeed needs the paths to the proper packages and *not* the dev RootFS contents, since it relates to the invocation of FEX's internal `thunkgen` tool (which needs headers matching the "endpoint" it's processing, i.e. host headers for HostLibs and devrootfs ones for GuestLibs).

So the libraries will still need to be passed to buildInputs, so no change is needed to this array.
