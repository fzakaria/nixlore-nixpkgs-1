From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cnijfilter_2_80: disable fortify hardening
Date: Wed, 27 Dec 2023 19:39:50 +0000
Message-ID: <276300.rc1437221551@nixpkgs.nixlore.dev>
In-Reply-To: <276300.patch.d4c1c32dc51c@nixpkgs.nixlore.dev>
References: <276300@nixpkgs.nixlore.dev> <276300.patch.d4c1c32dc51c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276300#discussion_r1437221551
X-GitHub-Login: risicle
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

Apparently we can get away with just disabling `fortify3`
