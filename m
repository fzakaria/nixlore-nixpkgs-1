From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnucash: fix missing Gnome launcher icon
Date: Sun, 29 Sep 2024 10:46:27 +0000
Message-ID: <345187.rc1780012958@nixpkgs.nixlore.dev>
In-Reply-To: <345187.rc1780012669@nixpkgs.nixlore.dev>
References: <345187@nixpkgs.nixlore.dev> <345187.rc1780012669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345187#discussion_r1780012958
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnucash/package.nix b/pkgs/by-name/gn/gnucash/package.nix
> @@ -131,6 +131,8 @@ stdenv.mkDerivation rec {
>  
>      wrapProgram $out/bin/finance-quote-wrapper \
>        --prefix PERL5LIB : "${with perlPackages; makeFullPerlPath [ JSONParse FinanceQuote ]}"
> +
> +    chmod +x $out/share/applications/gnucash.desktop

So that the Gnome launcher application menu will automatically show it if Gnucash is installed.
