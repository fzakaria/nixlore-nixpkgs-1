From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: update prometheus-client-mmap gem to fix aarch64
Date: Wed, 01 Jan 2025 16:57:25 +0000
Message-ID: <369636.rc1900431807@nixpkgs.nixlore.dev>
In-Reply-To: <369636.patch.34a0c1438c6e@nixpkgs.nixlore.dev>
References: <369636@nixpkgs.nixlore.dev> <369636.patch.34a0c1438c6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369636#discussion_r1900431807
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -322,8 +322,11 @@ in
>          '';
>        };
>        hash = if lib.versionAtLeast attrs.version "1.1.1"
> -        then "sha256-RsN5XWX7Mj2ORccM0eczY+44WXsbXNTnJVcCMvnOATk="
> -        else "sha256-XuQZPbFWqPHlrJvllkvLl1FjKeoAUbi8oKDrS2rY1KM=";
> +        then "sha256-pNzW2fQZDcuqu8apv3GU7lUC/H1cX5WRifBBQlbE8+s="
> +        else
> +          if lib.versionAtLeast attrs.version "1.1.1"

Huh? Does this make sense? This `then` block is never reached.
