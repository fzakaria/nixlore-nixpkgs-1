From: "struan-robertson" <struan-robertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libopenraw: init at 0.3.7
Date: Mon, 05 Feb 2024 14:12:08 +0000
Message-ID: <284862.rc1478319662@nixpkgs.nixlore.dev>
In-Reply-To: <284862.rc1476851991@nixpkgs.nixlore.dev>
References: <284862@nixpkgs.nixlore.dev> <284862.rc1476851991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284862#discussion_r1478319662
X-GitHub-Login: struan-robertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libopenraw/package.nix b/pkgs/by-name/li/libopenraw/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +      -e "s,GDK_PIXBUF_DIR=.*,GDK_PIXBUF_DIR=$out/lib/gdk-pixbuf-2.0/2.10.0/loaders,"
> +  '';
> +
> +  meta = with lib; {
> +    description = "RAW camerafile decoding library";
> +    homepage = "https://libopenraw.freedesktop.org";
> +    license = licenses.lgpl3Plus;
> +    platforms = [ "x86_64-linux" ];

Good thinking, using `binfmt.emulatedSystems = [ "aarch64-linux" ]` and `nixpkgs-review` I was able to build it under aarch64-linux.
