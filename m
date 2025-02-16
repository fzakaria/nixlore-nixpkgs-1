From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boxflat: init at 1.27.1
Date: Sun, 16 Feb 2025 03:19:50 +0000
Message-ID: <375229.rc1957231901@nixpkgs.nixlore.dev>
In-Reply-To: <375229.rc1949501688@nixpkgs.nixlore.dev>
References: <375229@nixpkgs.nixlore.dev> <375229.rc1949501688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375229#discussion_r1957231901
X-GitHub-Login: DaRacci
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

I'm not sure what you mean by double wrapping, I'm only wrapping the program once for the added data-path argument, are you referring to the setup-tools as another wrapper?

Is there another way to do this?
