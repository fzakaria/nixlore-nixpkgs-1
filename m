From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bilibili: refactor
Date: Mon, 23 Sep 2024 03:57:57 +0000
Message-ID: <332733.rc1770749506@nixpkgs.nixlore.dev>
In-Reply-To: <332733.rc1739726344@nixpkgs.nixlore.dev>
References: <332733@nixpkgs.nixlore.dev> <332733.rc1739726344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332733#discussion_r1770749506
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bilibili/package.nix b/pkgs/by-name/bi/bilibili/package.nix
> @@ -1,29 +1,40 @@
> [...]
> +{
> +  lib,
> +  stdenv,
> +  fetchurl,
> +  electron_30,
> +  dpkg,
> +  makeWrapper,
> +  commandLineArgs ? "",

@kirillrdy 
```nix
    pkgs.bilibili.override {
      commandLineArgs = "--ozone-platform-hint=wayland --enable-wayland-ime";
    }
