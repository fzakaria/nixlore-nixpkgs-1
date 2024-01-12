From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Fri, 12 Jan 2024 16:56:16 +0000
Message-ID: <276866.rc1450704822@nixpkgs.nixlore.dev>
In-Reply-To: <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1450704822
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,281 @@
> [...]
> +
> +          isSystemUser = true;
> +          createHome = true;
> +          useDefaultShell = true;
> +
> +          openssh.authorizedKeys = {
> +            inherit (cfg.server) keys;
> +          };

This allows the remote backup user to get an interactive shell, because it is not locking them into the relevant repository using `bupstash-serve`.

https://bupstash.io/doc/man/bupstash-serve.html
