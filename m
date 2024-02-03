From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Sat, 03 Feb 2024 00:05:09 +0000
Message-ID: <276866.rc1476884502@nixpkgs.nixlore.dev>
In-Reply-To: <276866.rc1476861377@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.rc1476861377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1476884502
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,666 @@
> [...]
> +                        };
> +
> +                        createRepository = mkOption {
> +                          type = bool;
> +                          default = false;
> +                          description = ''
> +                            Automatically creates the repository if not already done.
> +                            Will cause the job to fail if activated and the repository already exists.

The wording is not precise enough I think, what happens is : 
- If no repo exists and we set createRepo to true, then it will init a repo and remember it
- If the repo already exists before the first run (e.g, a common repo for multiple backups) then when trying to create it it will fail
