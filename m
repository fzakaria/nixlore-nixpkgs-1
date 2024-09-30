From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] webkitgtk: refactor top-level to deprecate default ABI version
Date: Mon, 30 Sep 2024 23:33:33 +0000
Message-ID: <345611.rc1781924662@nixpkgs.nixlore.dev>
In-Reply-To: <345611.rc1781912289@nixpkgs.nixlore.dev>
References: <345611@nixpkgs.nixlore.dev> <345611.rc1781912289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345611#discussion_r1781924662
X-GitHub-Login: khaneliman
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

I feel like I've seen differing opinions on this as to whether to encourage version pinning or not, to avoid having to maintain many versions of programs. I guess, in the context of gtk.. it makes sense because of how large the ABI changes are between versions and knowing that not all programs will be migrated easily...
