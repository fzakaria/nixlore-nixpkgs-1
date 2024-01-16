From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Tue, 16 Jan 2024 15:46:06 +0000
Message-ID: <276866.rc1453617872@nixpkgs.nixlore.dev>
In-Reply-To: <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1453617872
X-GitHub-Login: mweinelt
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

We should go even further and lock public keys into a specific repository. 

```
command="bupstash serve --allow-put /path/to/repo",restrict ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDZbNBRTSTAcAbNO1oCXKJYTHO8WY8ghILHsdQUUCJaU example
```

We probably don't require all of its complexity, but borgbackup has a a good example: https://github.com/NixOS/nixpkgs/blob/nixos-23.11/nixos/modules/services/backup/borgbackup.nix#L183-L204
