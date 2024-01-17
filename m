From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Wed, 17 Jan 2024 13:18:56 +0000
Message-ID: <276866.rc1455543340@nixpkgs.nixlore.dev>
In-Reply-To: <276866.rc1453617872@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.rc1453617872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1455543340
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,378 @@
> [...]
> +
> +          if [ "$1" != "bupstash" ]; then
> +            exit 1;
> +          fi
> +
> +          exec "$@"
> +        ''}"
> +      '';

It then means that a server has only access to a single repository, is it possible to have different jobs (with different keys) put data in the same repository ? How does it then interacts when trying to list contents ? (I will try to do a local test today to see how it works)
