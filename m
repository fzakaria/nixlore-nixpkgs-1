From: "rypervenche" <rypervenche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cns11643-kai: init at 0-unstable-2025-01-13
Date: Thu, 20 Mar 2025 23:09:08 +0000
Message-ID: <363429.rc2006585080@nixpkgs.nixlore.dev>
In-Reply-To: <363429.rc1983707190@nixpkgs.nixlore.dev>
References: <363429@nixpkgs.nixlore.dev> <363429.rc1983707190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363429#discussion_r2006585080
X-GitHub-Login: rypervenche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cn/cns11643-kai/package.nix b/pkgs/by-name/cn/cns11643-kai/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +stdenvNoCC.mkDerivation {
> +  pname = "cns11643-kai";
> +  version = "0-unstable-2024-09-13";
> +
> +  src = fetchzip {
> +    url = "https://www.cns11643.gov.tw/opendata/Fonts_Kai.zip";
> +    hash = "sha256-zKFzqCbf41hbg3G6ShGJTsA8YgsTbw3SHEETn476LZA=";
> +  };

It looks like the upstream does not have semantic releases and overwrites each font with the new release. I took a look at how Arch is doing it in their [AUR package](https://aur.archlinux.org/packages/ttf-twcns-fonts) and they created a repository to store the fonts, however it hasn't been updated in a while.

I went ahead and created a GitHub repository to hold the font, as well as a little update script that I'll automate in the near future so I'll know when a new release comes out for the font. I've updated the package.nix file and squashed the changes.

Please let me know if anything else needs to be changed. Thanks!
