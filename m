From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: handle *Phases variables __structuredAttrs-agnostically (round 2)
Date: Sat, 02 Nov 2024 13:03:16 +0000
Message-ID: <352709.rc1826565993@nixpkgs.nixlore.dev>
In-Reply-To: <352709.r2411234446@nixpkgs.nixlore.dev>
References: <352709@nixpkgs.nixlore.dev> <352709.r2411234446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352709#discussion_r1826565993
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-xdist/setup-hook.sh b/pkgs/development/python-modules/pytest-xdist/setup-hook.sh
> @@ -9,15 +9,8 @@ pytestXdistHook() {
> [...]
> -        fi
> -        appendToVar preDistPhases $_preDistPhases
> -        unset _preDistPhases
> +        # Insert pytestXdistHook before pytestCheckPhase
> +        replaceElement preDistPhases pytestCheckPhase pytestXdistHook pytestCheckPhase
>      else
>          appendToVar preDistPhases pytestXdistHook
>      fi

This would equally well be handled by fixing when `pytestCheckPhase` runs.
