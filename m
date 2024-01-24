From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deskreen: init at 2.0.4
Date: Wed, 24 Jan 2024 21:24:58 +0000
Message-ID: <282044.rc1465560825@nixpkgs.nixlore.dev>
In-Reply-To: <282044.rc1464254412@nixpkgs.nixlore.dev>
References: <282044@nixpkgs.nixlore.dev> <282044.rc1464254412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282044#discussion_r1465560825
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deskreen/package.nix b/pkgs/by-name/de/deskreen/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +    url = "https://github.com/pavlobu/deskreen/releases/download/v${finalAttrs.version}/Deskreen-${finalAttrs.version}.AppImage";
> +    hash = "sha256-0jI/mbXaXanY6ay2zn+dPWGvsqWRcF8aYHRvfGVsObE=";
> +  };
> +
> +  deskreenUnwrapped = appimageTools.wrapType2 {
> +    name = "deskreen";
> +    src = finalAttrs.src;
> +    extraPkgs = pkgs: with pkgs; [

I know nothing about appimageTools, but looking at the Nixpkgs, I have seen many of  them that declare only lib, stdenv, fetchers and appimageTools in the input set; when they use extraPackages, they do not declare them on the input set.

So, my suggestion (with big grains of salt) would be remove them from input attrset.
