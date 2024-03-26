From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wslay: fix package
Date: Tue, 26 Mar 2024 09:46:09 +0000
Message-ID: <298958.rc1538899745@nixpkgs.nixlore.dev>
In-Reply-To: <298958.rc1538815720@nixpkgs.nixlore.dev>
References: <298958@nixpkgs.nixlore.dev> <298958.rc1538815720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298958#discussion_r1538899745
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ws/wslay/package.nix b/pkgs/by-name/ws/wslay/package.nix
> @@ -12,22 +20,21 @@ stdenv.mkDerivation rec {
>    };
>  
>    strictDeps = true;
> +  postPatch = ''
> +    sed -i 's!add_stylesheet!add_css_file!' doc/sphinx/conf.py.in
> +  '';

Thank you for your reviewing! You helped me a lot on nixpkgs PRs.
