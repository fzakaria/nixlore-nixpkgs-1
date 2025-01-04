From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrbk: add snapshotOnly option
Date: Sat, 04 Jan 2025 22:53:11 +0000
Message-ID: <369480.rc1903163985@nixpkgs.nixlore.dev>
In-Reply-To: <369480.patch.acf701b49a76@nixpkgs.nixlore.dev>
References: <369480@nixpkgs.nixlore.dev> <369480.patch.acf701b49a76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369480#discussion_r1903163985
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/btrbk.nix b/nixos/modules/services/backup/btrbk.nix
> @@ -185,6 +185,17 @@ in
>                    Setting it to null disables the timer, thus this instance can only be started manually.
>                  '';
>                };
> +              snapshotOnly = mkOption {

This option toggles between "snapshot" and "run" subcommand, thus preventing us from adding/using subcommand other than these two. Will "resume" or "prune" also be helpful in some cases? If so, we should add a "subcommand" option which defaults to "run" instead.
