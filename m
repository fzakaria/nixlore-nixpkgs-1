From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rygel: include the PipeWire GStreamer plugin
Date: Thu, 14 Nov 2024 07:25:08 +0000
Message-ID: <355558.rc1841688744@nixpkgs.nixlore.dev>
In-Reply-To: <355558.patch.816a7437f985@nixpkgs.nixlore.dev>
References: <355558@nixpkgs.nixlore.dev> <355558.patch.816a7437f985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355558#discussion_r1841688744
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ry/rygel/package.nix b/pkgs/by-name/ry/rygel/package.nix
> @@ -95,6 +96,12 @@ stdenv.mkDerivation (finalAttrs: {
>      patchShebangs data/xml/process-xml.py
>    '';
>  
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "${pipewire}/lib/gstreamer-1.0"

Why not just add it to `buildInputs` and have the hook pick it up automatically?
