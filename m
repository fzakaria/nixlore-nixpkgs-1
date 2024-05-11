From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: log hooks as they run (take II)
Date: Sat, 11 May 2024 18:48:11 +0000
Message-ID: <310387.rc1597492234@nixpkgs.nixlore.dev>
In-Reply-To: <310387.patch.7acc35660635@nixpkgs.nixlore.dev>
References: <310387@nixpkgs.nixlore.dev> <310387.patch.7acc35660635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310387#discussion_r1597492234
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1558,9 +1615,7 @@ runPhase() {
>      if [[ "$curPhase" = installCheckPhase && -z "${doInstallCheck:-}" ]]; then return; fi
>      if [[ "$curPhase" = distPhase && -z "${doDist:-}" ]]; then return; fi
>  
> -    if [[ -n $NIX_LOG_FD ]]; then
> -        echo "@nix { \"action\": \"setPhase\", \"phase\": \"$curPhase\" }" >&"$NIX_LOG_FD"
> -    fi

Glad to see this change!
