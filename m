From: "SergioRibera" <SergioRibera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplemoji: init at 0.2.0
Date: Sat, 29 Jun 2024 05:45:02 +0000
Message-ID: <320146.rc1659608820@nixpkgs.nixlore.dev>
In-Reply-To: <320146.rc1659529340@nixpkgs.nixlore.dev>
References: <320146@nixpkgs.nixlore.dev> <320146.rc1659529340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320146#discussion_r1659608820
X-GitHub-Login: SergioRibera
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

> I mean, the fonts package is just fonts, it's not a library. It makes no sense to put it in there.

I'm afraid not, the application doesn't embed the source in the final binary, it loads it at runtime so the sources are as a runtime dependency, maybe a good idea is to add a configuration parameter so they can change the source, but I don't know how to do that.

> The `autoPatchelfHook` needs to be put in `nativeBuildInputs` of course

My mistake, I'll fix it in a couple of hours please
