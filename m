From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] webkitgtk: refactor top-level to deprecate default ABI version
Date: Thu, 03 Oct 2024 07:19:54 +0000
Message-ID: <345611.rc1785745879@nixpkgs.nixlore.dev>
In-Reply-To: <345611.rc1781912289@nixpkgs.nixlore.dev>
References: <345611@nixpkgs.nixlore.dev> <345611.rc1781912289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345611#discussion_r1785745879
X-GitHub-Login: jtojnar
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

I generally prefer aliases since they are disallowed in Nixpkgs and ofborg will check for them. But we will need to clean up the tree before we can proceed with that.
