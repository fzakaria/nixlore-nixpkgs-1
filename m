From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders: init addTmateBreakpoint
Date: Thu, 15 Aug 2024 19:40:31 +0000
Message-ID: <334924.rc1718903087@nixpkgs.nixlore.dev>
In-Reply-To: <334924.patch.ce2e243ad9af@nixpkgs.nixlore.dev>
References: <334924@nixpkgs.nixlore.dev> <334924.patch.ce2e243ad9af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334924#discussion_r1718903087
X-GitHub-Login: roberth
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

Maybe factor these two lines out so you can put an explicit breakpoint call anywhere in the derivation build script?
