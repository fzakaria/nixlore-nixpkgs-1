From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] webkitgtk: refactor top-level to deprecate default ABI version
Date: Tue, 01 Oct 2024 00:22:39 +0000
Message-ID: <345611.rc1781975989@nixpkgs.nixlore.dev>
In-Reply-To: <345611.rc1781912289@nixpkgs.nixlore.dev>
References: <345611@nixpkgs.nixlore.dev> <345611.rc1781912289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345611#discussion_r1781975989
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

Another thing is that the three abi versions (4_0, 4_1, 6_0) are on the same version of webkitgtk, those suffixes don't indicate the version of webkitgtk being used.
