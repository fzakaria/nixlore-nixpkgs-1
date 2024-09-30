From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] webkitgtk: refactor top-level to deprecate default ABI version
Date: Mon, 30 Sep 2024 23:26:30 +0000
Message-ID: <345611.rc1781912289@nixpkgs.nixlore.dev>
In-Reply-To: <345611.patch.b9a93b632915@nixpkgs.nixlore.dev>
References: <345611@nixpkgs.nixlore.dev> <345611.patch.b9a93b632915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345611#discussion_r1781912289
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23698,21 +23698,23 @@ with pkgs;
> [...]
>  
> -  webkitgtk_6_0 = webkitgtk.override {
> +  webkitgtk_6_0 = webkitgtk_4_0.override {
>      libsoup = libsoup_3;
>      gtk3 = gtk4;
>    };
>  
> +  webkitgtk = webkitgtk_4_0;

Unsure if this would be preferable to move to aliases.nix with a warn to explicitly set the ABI version instead of relying on whichever is provided by default. (I think this would be better)
