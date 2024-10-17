From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glycin-loaders: 1.0.1 -> 1.1.1
Date: Thu, 17 Oct 2024 21:48:43 +0000
Message-ID: <349368.rc1805485050@nixpkgs.nixlore.dev>
In-Reply-To: <349368.patch.096186d8744c@nixpkgs.nixlore.dev>
References: <349368@nixpkgs.nixlore.dev> <349368.patch.096186d8744c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349368#discussion_r1805485050
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glycin-loaders/package.nix b/pkgs/by-name/gl/glycin-loaders/package.nix
> @@ -47,14 +50,23 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    buildInputs = [
> +    gobject-introspection
>      gtk4 # for GdkTexture
>      cairo
> +    lcms2
>      libheif
>      libxml2 # for librsvg crate
> +    librsvg

I wonder if we need to adjust the sandbox path adjustment for fontconfig (likely for rendering fonts in svg). **Edit:** looks like it is [determined dynamically](https://gitlab.gnome.org/sophie-h/glycin/-/blob/82dc45db32e993dd8487e3db8302b367b99813bd/glycin/src/fontconfig.rs) after https://gitlab.gnome.org/sophie-h/glycin/-/commit/693385e1047901b937b24afaddf5bb0c69d65c52.
