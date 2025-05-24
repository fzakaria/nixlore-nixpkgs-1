From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parabolic: patch executable paths
Date: Sat, 24 May 2025 01:41:53 +0000
Message-ID: <407695.rc2105659685@nixpkgs.nixlore.dev>
In-Reply-To: <407695.rc2105483075@nixpkgs.nixlore.dev>
References: <407695@nixpkgs.nixlore.dev> <407695.rc2105483075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407695#discussion_r2105659685
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parabolic/package.nix b/pkgs/by-name/pa/parabolic/package.nix
> @@ -40,6 +40,10 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-B8/e5urhy5tAgHNd/PR3HlNQd0M0CxgC56nArFGlQ9c=";
>    };
>  
> +  patches = [
> +    ./wrap-workaround.patch
> +  ];

The issue with this is that `org.nickvision.tubeconverter.{gnome,qt}` is not located in `$out/bin` so the desktop file will not work as intended since the binary is named `$out/bin/org.nickvision.tubeconverter` and just is an exec command to the executable located in `$out/lib/org.nickvision.tubeconverter/org.nickvision.tubeconverter.{gnome,qt}`
