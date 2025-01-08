From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sollya: fix cross build
Date: Wed, 08 Jan 2025 18:13:25 +0000
Message-ID: <372167.rc1907600933@nixpkgs.nixlore.dev>
In-Reply-To: <372167.rc1907598648@nixpkgs.nixlore.dev>
References: <372167@nixpkgs.nixlore.dev> <372167.rc1907598648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372167#discussion_r1907600933
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sollya/package.nix b/pkgs/by-name/so/sollya/package.nix
> @@ -26,6 +26,10 @@ stdenv.mkDerivation rec {
>      fplll
>    ];
>  
> +  configureFlags = [
> +    "--with-xml2-config=${lib.getExe' (lib.getDev libxml2) "xml2-config"}"
> +  ];

It does, but it will give you the wrong output. For example the native `xml2-config --libs`: `-L/nix/store/shg1vgcjxghqxhl0sifwgr0g2zg6bbv7-libxml2-2.13.4/lib`
