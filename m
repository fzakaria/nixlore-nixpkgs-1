From: "jessie-ross" <jessie-ross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] command-not-found: disable by default, simplify, document
Date: Fri, 13 Jun 2025 12:44:47 +0000
Message-ID: <416425.rc2145017912@nixpkgs.nixlore.dev>
In-Reply-To: <416425.patch.0309303c7ee9@nixpkgs.nixlore.dev>
References: <416425@nixpkgs.nixlore.dev> <416425.patch.0309303c7ee9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416425#discussion_r2145017912
X-GitHub-Login: jessie-ross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/command-not-found/command-not-found.nix b/nixos/modules/programs/command-not-found/command-not-found.nix
> @@ -54,47 +60,24 @@ in
> [...]
>        command_not_found_handle() {
> -        local p='${commandNotFound}/bin/command-not-found'
> -        if [ -x "$p" ] && [ -f '${cfg.dbPath}' ]; then
> -          # Run the helper program.
> -          "$p" "$@"
> -          # Retry the command if we just installed it.
> -          if [ $? = 126 ]; then
> -            "$@"

13 year old code that doesn't do anything - today we install and run the command immediately if `NIX_AUTO_RUN` is set.
