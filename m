From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraria-map-editor: init at 5.0.0-beta15
Date: Fri, 13 Feb 2026 17:34:03 +0000
Message-ID: <422025.rc2805327712@nixpkgs.nixlore.dev>
In-Reply-To: <422025.patch.ca30d64975ba@nixpkgs.nixlore.dev>
References: <422025@nixpkgs.nixlore.dev> <422025.patch.ca30d64975ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422025#discussion_r2805327712
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terraria-map-editor/package.nix b/pkgs/by-name/te/terraria-map-editor/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    cp -r publish/* $out/bin/
> +    cp ${xorg.libX11}/lib/libX11.so.6 $out/bin/
> +    cp ${xorg.libICE}/lib/libICE.so.6 $out/bin/
> +    cp ${xorg.libSM}/lib/libSM.so.6 $out/bin/

the xorg packages are now top-level, if you could adjust this that would be great. Although, I am curious, do you specifically need these to be in `$out/bin`? I find this really weird.
