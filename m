From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre-web: fix ebook conversion missing config_binariesdir setting
Date: Sun, 09 Mar 2025 15:03:33 +0000
Message-ID: <366642.rc1986345296@nixpkgs.nixlore.dev>
In-Reply-To: <366642.patch.801eacddccaa@nixpkgs.nixlore.dev>
References: <366642@nixpkgs.nixlore.dev> <366642.patch.801eacddccaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366642#discussion_r1986345296
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/calibre-web.nix b/nixos/modules/services/web-apps/calibre-web.nix
> @@ -121,6 +121,7 @@ in
>          ]
>          ++ optional (cfg.options.calibreLibrary != null) "config_calibre_dir = '${cfg.options.calibreLibrary}'"
>          ++ optional cfg.options.enableBookConversion "config_converterpath = '${pkgs.calibre}/bin/ebook-convert'"
> +        ++ optional cfg.options.enableBookConversion "config_binariesdir = '${pkgs.calibre}/bin/'"

We can combine this with the above list by using lib.optionals
