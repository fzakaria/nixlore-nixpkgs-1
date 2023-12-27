From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cnijfilter_2_80: disable fortify hardening
Date: Wed, 27 Dec 2023 20:24:56 +0000
Message-ID: <276300.rc1437239089@nixpkgs.nixlore.dev>
In-Reply-To: <276300.rc1437221551@nixpkgs.nixlore.dev>
References: <276300@nixpkgs.nixlore.dev> <276300.rc1437221551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276300#discussion_r1437239089
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/cnijfilter_2_80/default.nix b/pkgs/misc/cups/drivers/cnijfilter_2_80/default.nix
> @@ -100,6 +100,10 @@ stdenv.mkDerivation {
>       them, it undoes the --set-rpath.  this prevents that. */
>    dontPatchELF = true;
>  
> +  # fortify hardening makes the filter crash
> +  # https://github.com/NixOS/nixpkgs/issues/276125
> +  hardeningDisable = [ "fortify" ];

cool, I did not know about this one.
