From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Wed, 17 Jan 2024 15:26:44 +0000
Message-ID: <276866.rc1455855232@nixpkgs.nixlore.dev>
In-Reply-To: <276866.rc1453617872@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.rc1453617872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1455855232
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

I tried it, you can indeed have a single repository and multiple keys. Each key will only be able to see its associated content
