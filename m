From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/no-x-libs: add ghostscript
Date: Tue, 26 Dec 2023 22:41:58 +0000
Message-ID: <272552.rc1436635284@nixpkgs.nixlore.dev>
In-Reply-To: <272552.rc1425954564@nixpkgs.nixlore.dev>
References: <272552@nixpkgs.nixlore.dev> <272552.rc1425954564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272552#discussion_r1436635284
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/no-x-libs.nix b/nixos/modules/config/no-x-libs.nix
> @@ -34,6 +34,7 @@ with lib;
>        ffmpeg_5 = super.ffmpeg_5.override { ffmpegVariant = "headless"; };
>        # dep of graphviz, libXpm is optional for Xpm support
>        gd = super.gd.override { withXorg = false; };
> +      ghostscript = super.ghostscript.override { cupsSupport = false; x11Support = false; };

Yes, significantly. 

```
 ➜ command nix-build --expr 'with import ./. { }; (ghostscript.override { cupsSupport = true; x11Support = false; })' --out result-with-cups
 ➜ command nix-build --expr 'with import ./. { }; (ghostscript.override { cupsSupport = false; x11Support = false; })' --out-link result-without-cups
 ➜ nix path-info -Sh ./result-with-cups
/nix/store/xhylpmfkyskcn7ql3gvya20xvcdwag42-ghostscript-10.02.1  195.0M
 ➜ nix path-info -Sh ./result-without-cups
/nix/store/6x3bd72jrlr47ljnf6yfxn9im9zhq9ka-ghostscript-10.02.1   99.2M
```
