From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Wed, 17 Jan 2024 15:09:59 +0000
Message-ID: <276866.rc1455813870@nixpkgs.nixlore.dev>
In-Reply-To: <276866.rc1453773968@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.rc1453773968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1455813870
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,378 @@
> [...]
> +                        };
> +                      };
> +                    }
> +                  )
> +                );
> +                default = [ ];
> +                description = "List of repositories to backup to.";
> +              };

So now we have three ways to configure a repository : 

- `uri`: giving the path (or the `ssh://...` uri) that will be put into `BUPSTASH_REPOSITORY`
- `ssh`, using the attributes already defined and that will put the ssh command into `BUPSTASH_REPOSITORY_COMMAND`
- `command`, allowing an arbitrary command to be set in `BUPSTASH_REPOSITORY_COMMAND`
