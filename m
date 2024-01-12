From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Fri, 12 Jan 2024 16:22:48 +0000
Message-ID: <276866.rc1450669150@nixpkgs.nixlore.dev>
In-Reply-To: <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1450669150
X-GitHub-Login: mweinelt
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

Please reduce the amount of scripting, use `lib.cli.toGNUCommandLine` where possible, and create one systemd unit per backup job and target repository, to allow managing/monitoring those separately. Furthermore:

- The SSH hostkey should be configured, and not determined by an ad-hoc ssh-keyscan: [programs.ssh.knownHosts](https://search.nixos.org/options?channel=23.11&from=0&size=50&sort=relevance&type=packages&query=ssh.kn)
- The `bupstash init` call should really happen in `ExecStartPre=`, because it is not the actual backup task, but preparation
- Pre- and post-jobs should use `ExecStartPre=` and `ExecStopPost=` instead of being crammed into the script, they also need to be executed with elevated permissions, to allow doing things like creating/deleting snapshots
- Allow the programs error message to speak for themselves. If they are insufficient, create an issue upstream.
- Passing values via environment variables would make this more structured, e.g. via `BUPSTASH_REPOSITORY` and `BUPSTASH_KEY`
