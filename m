From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Fri, 02 Feb 2024 23:15:34 +0000
Message-ID: <276866.rc1476861377@nixpkgs.nixlore.dev>
In-Reply-To: <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1476861377
X-GitHub-Login: piegamesde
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

This implies that the user would have to first do a run with the option enabled and then disable it for the subsequent runs. It would be preferable for the option to be idempotent, i.e. that once a repo is created this is ignored.
