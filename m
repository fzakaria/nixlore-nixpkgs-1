From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.hanabi: init at 0-unstable-2024-12-01
Date: Fri, 03 Jan 2025 06:48:38 +0000
Message-ID: <366915.rc1901510249@nixpkgs.nixlore.dev>
In-Reply-To: <366915.patch.334649c6efc9@nixpkgs.nixlore.dev>
References: <366915@nixpkgs.nixlore.dev> <366915.patch.334649c6efc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366915#discussion_r1901510249
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/hanabi/default.nix b/pkgs/desktops/gnome/extensions/hanabi/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +  postPatch = ''
> +    patchShebangs build-aux/meson-postinstall.sh src/renderer/renderer.js
> +    sed -i 's/"45", "46"/"45", "46", "47"/' src/metadata.json.in
> +  '';
> +
> +  postFixup = ''
> +    mkdir $out/share/gnome-shell/extensions/hanabi-extension@jeffshee.github.io/schemas/
> +    install -m0755 $src/src/schemas/io.github.jeffshee.hanabi-extension.gschema.xml \

Why copy it from source rather than the original installation location like the compiled one?
