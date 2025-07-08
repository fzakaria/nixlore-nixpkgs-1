From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eudic: resolve inability to play pronunciation audio
Date: Tue, 08 Jul 2025 01:47:36 +0000
Message-ID: <423322.rc2191312636@nixpkgs.nixlore.dev>
In-Reply-To: <423322.patch.419e511fc82f@nixpkgs.nixlore.dev>
References: <423322@nixpkgs.nixlore.dev> <423322.patch.419e511fc82f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423322#discussion_r2191312636
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eu/eudic/package.nix b/pkgs/by-name/eu/eudic/package.nix
> @@ -59,28 +64,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      --set-key="Exec" --set-value="eudic %F"
> +    mkdir -p $out/bin
> +    cp -r usr/share $out/share
>      makeWrapper $out/share/eusoft-eudic/eudic $out/bin/eudic \
> -      --inherit-argv0
> +      --inherit-argv0 \
> +      --set GST_PLUGIN_PATH $out/share/eusoft-eudic/gstreamer-1.0 \
> +      --set GST_PLUGIN_SYSTEM_PATH $out/share/eusoft-eudic/gstreamer-1.0

Why we need to set two of them together?
