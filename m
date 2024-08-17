From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders: init addTmateBreakpoint
Date: Sat, 17 Aug 2024 03:18:52 +0000
Message-ID: <334924.rc1720587365@nixpkgs.nixlore.dev>
In-Reply-To: <334924.rc1718903087@nixpkgs.nixlore.dev>
References: <334924@nixpkgs.nixlore.dev> <334924.rc1718903087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334924#discussion_r1720587365
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -591,6 +591,43 @@ rec {
> [...]
> +          local no_color='\033[0m'
> +
> +          echo -e "''${red}build failed in ''${curPhase} with exit code ''${exitCode}''${no_color}"
> +          echo -e "''${red}### WARNING ###''${no_color}"
> +          echo -e "''${red}${warningMessage}''${no_color}"
> +
> +          printf "To attach using tmate:\n\n"
> +          ${util-linux}/bin/script -qefc "${tmate}/bin/tmate -F"

Currently, to call the hook explicitly, you just have to place an `exit 1;` anywhere. For me, the point of the hook is to drop you in where a derivation fails. Are you proposing not doing that and instead making it a function you call from in the drv phase,  rather than `exit 1` to call the hook? Not sure what is meant by "factor these two lines out" otherwise, can you explain more?
