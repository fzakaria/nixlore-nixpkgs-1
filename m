From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qqmusic: init at 1.1.5
Date: Tue, 21 May 2024 08:14:02 +0000
Message-ID: <312961.rc1607855110@nixpkgs.nixlore.dev>
In-Reply-To: <312961.patch.e7ce805987b8@nixpkgs.nixlore.dev>
References: <312961@nixpkgs.nixlore.dev> <312961.patch.e7ce805987b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312961#discussion_r1607855110
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qq/qqmusic/package.nix b/pkgs/by-name/qq/qqmusic/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +    xorg.libXtst
> +  ];
> +in
> +stdenv.mkDerivation {
> +  pname = "qqmusic";
> +  version = "1.1.5";
> +  src = fetchurl {
> +    url = "https://dldir1.qq.com/music/clntupate/linux/deb/qqmusic_1.1.5_amd64_.deb";

Consider referring to the package version in the download link, via `finalAttrs`
```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "qqmusic";
  version = "1.1.5";
  src = fetchurl {
    url = "https://dldir1.qq.com/music/clntupate/linux/deb/qqmusic_${finalAttrs.version}_amd64_.deb";
```
