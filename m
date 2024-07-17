From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vaultwarden.webvault: unbreak on aarch64
Date: Wed, 17 Jul 2024 07:55:03 +0000
Message-ID: <327019.rc1680602239@nixpkgs.nixlore.dev>
In-Reply-To: <327019@nixpkgs.nixlore.dev>
References: <327019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327019#discussion_r1680602239
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/vaultwarden/default.nix b/pkgs/tools/security/vaultwarden/default.nix
> @@ -1,10 +1,10 @@
> [...]
>  , pkg-config, openssl
>  , libiconv, Security, CoreServices, SystemConfiguration
> -, dbBackend ? "sqlite", libmysqlclient, postgresql }:
> +, dbBackend ? "sqlite", libmysqlclient, postgresql, python3 }:
>  
>  let
> -  webvault = callPackage ./webvault.nix {};
> +  webvault = callPackage ./webvault.nix { inherit python3; };

We don't need to pass python through here and it kinda hides why we actually need to overwrite it.
