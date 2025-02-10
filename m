From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boxflat: init at 1.27.1
Date: Mon, 10 Feb 2025 16:45:35 +0000
Message-ID: <375229.rc1949501688@nixpkgs.nixlore.dev>
In-Reply-To: <375229.patch.214f6bd2bb6b@nixpkgs.nixlore.dev>
References: <375229@nixpkgs.nixlore.dev> <375229.patch.214f6bd2bb6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375229#discussion_r1949501688
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/boxflat/package.nix b/pkgs/by-name/bo/boxflat/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +    mkdir -p $out/{usr/share/boxflat,lib/udev/rules.d,share/icons}
> +    cp -r data "$out/usr/share/boxflat/"
> +    cp -r icons $out/share/icons/hicolor
> +    cp udev/99-boxflat.rules "$out/lib/udev/rules.d/"
> +  '';
> +
> +  postInstall = ''
> +    wrapProgram "$out/bin/boxflat" \

We are not double wrapping here, are we?
