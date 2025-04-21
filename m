From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] via: add support for darwin
Date: Mon, 21 Apr 2025 12:49:51 +0000
Message-ID: <375885.rc2052348408@nixpkgs.nixlore.dev>
In-Reply-To: <375885.patch.e33c930bb7ac@nixpkgs.nixlore.dev>
References: <375885@nixpkgs.nixlore.dev> <375885.patch.e33c930bb7ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375885#discussion_r2052348408
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/via/package.nix b/pkgs/by-name/vi/via/package.nix
> @@ -1,44 +1,39 @@
> [...]
> -    cp -r ${appimageContents}/usr/share/icons $out/share
> -
> -    mkdir -p $out/etc/udev/rules.d
> -    echo 'KERNEL=="hidraw*", SUBSYSTEM=="hidraw", MODE="0666", TAG+="uaccess", TAG+="udev-acl"' > $out/etc/udev/rules.d/92-viia.rules
> -  '';
> -
> -  meta = with lib; {
> +  metaCommon = with lib; {

Could you remove `with lib;`, and change `with maintainers; []` to `with lib.maintainers; []`. Minimize the scope was always a good idea
