From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trilium-next-{desktop,server}: init at 0.90.12
Date: Mon, 09 Dec 2024 11:45:14 +0000
Message-ID: <356930.rc1875838863@nixpkgs.nixlore.dev>
In-Reply-To: <356930.patch.4fcdf7069292@nixpkgs.nixlore.dev>
References: <356930@nixpkgs.nixlore.dev> <356930.patch.4fcdf7069292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356930#discussion_r1875838863
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trilium-next-desktop/package.nix b/pkgs/by-name/tr/trilium-next-desktop/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +      (makeDesktopItem {
> +        name = "Trilium";
> +        exec = "trilium";
> +        icon = "trilium";
> +        comment = meta.description;
> +        desktopName = "TriliumNext Notes";
> +        categories = [ "Office" ];
> +        startupWMClass = "trilium notes next";

Can you double check please that the `StartupWMClass` is correct?

I believe on GNOME the WM class is case sensitive: https://www.reddit.com/r/emacs/comments/1dm0v6g/comment/l9sy73c/?utm_source=share&utm_medium=web3x&utm_name=web3xcss&utm_term=1&utm_content=share_button

For Debian installs, I've opted for `Trilium Notes Next` as the WM class, based on what I saw through the Gnome Looking Glass.
