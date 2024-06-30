From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplemoji: init at 0.2.0
Date: Sun, 30 Jun 2024 19:16:44 +0000
Message-ID: <320146.rc1660236931@nixpkgs.nixlore.dev>
In-Reply-To: <320146.rc1659529340@nixpkgs.nixlore.dev>
References: <320146@nixpkgs.nixlore.dev> <320146.rc1659529340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320146#discussion_r1660236931
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simplemoji/package.nix b/pkgs/by-name/si/simplemoji/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    libxkbcommon.dev
> +    wayland
> +    xorg.libxcb
> +    xorg.libX11
> +  ];
> +
> +  runtimeDependencies = [
> +    noto-fonts-color-emoji

If you are not playing tricks on searching fonts (well if you definitely want to bind the font, you should), it uses fontconfig. There should be some fontconfig environment variables, and you can wrap your binary with it. But it seems that other emoji pickers don't specially handle this, so they actually don't care about whether they can be displayed or not.

Or maybe you need to use a set of SVG to display emojis instead of directly displaying fonts.
