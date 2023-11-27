From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeFontsConf: add impureFontDirectories argument
Date: Mon, 27 Nov 2023 10:44:19 +0000
Message-ID: <270245.rc1405968810@nixpkgs.nixlore.dev>
In-Reply-To: <270245.rc1405954040@nixpkgs.nixlore.dev>
References: <270245@nixpkgs.nixlore.dev> <270245.rc1405954040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270245#discussion_r1405968810
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fontconfig/make-fonts-conf.xsl b/pkgs/development/libraries/fontconfig/make-fonts-conf.xsl
> @@ -23,29 +24,26 @@
> [...]
>        <cachedir>/var/cache/fontconfig</cachedir>
> +      <xsl:text>&#0010;</xsl:text>
> 
>        <include ignore_missing="yes">/etc/fonts/conf.d</include>
> +      <xsl:text>&#0010;</xsl:text>
> 
>        <dir prefix="xdg">fonts</dir>
> +      <xsl:text>&#0010;</xsl:text>

Purely cosmetic: it splits each `<dir>` entry on its own line (like the stylesheet already does for `$fontDirectories`), to make the output a bit more readable.
