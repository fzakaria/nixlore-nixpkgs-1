From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Tue, 16 Jan 2024 14:47:40 +0000
Message-ID: <276866.rc1453535397@nixpkgs.nixlore.dev>
In-Reply-To: <276866.rc1450669150@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.rc1450669150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1453535397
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

I think the best approach to allow for concurrent execution is to move the hooks into dedicated systemd units. The setup could be as follows:

- pre-hook:
  - `Before=`
    - put-jobs
  - `Type=exec`
  - `RemainAfterExit=true` (so it will only run once)
- put job(s):
  - `Wants=`
    - pre-hook, post-hook
- post-hook
  - `Type=exec`
  - `After=`
    - put-jobs
  - `ExecStopPost=systemctl stop pre-hook`
