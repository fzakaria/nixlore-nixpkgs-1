From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.breeze-icons: fix cross compilation
Date: Tue, 17 Feb 2026 21:10:49 +0000
Message-ID: <421756.rc2819104604@nixpkgs.nixlore.dev>
In-Reply-To: <421756.patch.8d548a27b365@nixpkgs.nixlore.dev>
References: <421756@nixpkgs.nixlore.dev> <421756.patch.8d548a27b365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421756#discussion_r2819104604
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/frameworks/breeze-icons/default.nix b/pkgs/kde/frameworks/breeze-icons/default.nix
> @@ -20,6 +27,12 @@ mkKdeDerivation {
>    # lots of icons, takes forever, does absolutely nothing
>    dontStrip = true;
>  
> +  postInstall = ''
> +    mkdir -p $devtools/bin
> +    install -m755 bin/generate-symbolic-dark $devtools/bin/generate-symbolic-dark

Can we use `INSTALL_HOST_TOOLS` to avoid doing this manually?
