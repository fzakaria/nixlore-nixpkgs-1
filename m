From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calibre: 7.16.0 -> 7.20.0, migrate to by-name, format with nixfmt-rfc-style
Date: Sun, 20 Oct 2024 00:10:29 +0000
Message-ID: <349884.rc1807523151@nixpkgs.nixlore.dev>
In-Reply-To: <349884.patch.74af7e5c2279@nixpkgs.nixlore.dev>
References: <349884@nixpkgs.nixlore.dev> <349884.patch.74af7e5c2279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349884#discussion_r1807523151
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
> @@ -1,43 +1,47 @@
> [...]
> +  wrapGAppsHook3,
> +  popplerSupport ? true,
> +  speechSupport ? true,
> +  unrarSupport ? false,
>  }:
>  
> +let
> +  podofo = podofo010;

such overrides recommend to keep in all-packages.nix

https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#changing-implicit-attribute-defaults
