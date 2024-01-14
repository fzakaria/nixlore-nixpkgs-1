From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Sun, 14 Jan 2024 18:56:14 +0000
Message-ID: <276866.rc1451785785@nixpkgs.nixlore.dev>
In-Reply-To: <276866.rc1450669150@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.rc1450669150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1451785785
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,281 @@
> [...]
> +                          } \
> +                          :: ${if (job.command == null) then builtins.toString job.paths else job.command}
> +                      ''
> +                    )
> +                    job.repositories
> +                  )
> +                  ++ [ job.postStash ]
> +                );

What semantic would be preferable for `preHook` and `postHook` ? When we split the backup into individual units by repositories, we can either run `preHook` before each backup to a repository (which might bring concurrency issues) or once before all repositories (the same applying to `postHook`)
