From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: handle *Phases variables __structuredAttrs-agnostically (round 2)
Date: Sun, 03 Nov 2024 00:10:39 +0000
Message-ID: <352709.rc1826876250@nixpkgs.nixlore.dev>
In-Reply-To: <352709.rc1826565831@nixpkgs.nixlore.dev>
References: <352709@nixpkgs.nixlore.dev> <352709.rc1826565831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352709#discussion_r1826876250
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-forked/setup-hook.sh b/pkgs/development/python-modules/pytest-forked/setup-hook.sh
> @@ -17,15 +17,8 @@ pytestForkedHook() {
> [...]
> -        fi
> -        appendToVar preDistPhases $_preDistPhases
> -        unset _preDistPhases
> +        # Insert pytestForkedHook before pytestCheckPhase
> +        replaceElement preDistPhases pytestCheckPhase pytestForkedHook pytestCheckPhase
>      else
>          appendToVar preDistPhases pytestForkedHook
>      fi

> For `pytest-forked`... first of all it's really odd that `pytestCheckPhase` runs in **`preDistPhases`** and not in either `checkPhase` or `installCheckPhase`.

The `check*` arguments of `buildPython*` are mapped to `installCheck*` attributes, probably due to historical reasons. I also think `pytestCheckPhase` is semantically an `installCheckPhase` implementation.

> Imho, `pytestCheckPhase` should run in `installCheckPhase` - and then `pytest-forked` could run as a `preInstallCheckHook`. That would be the proper solution.

You bet.

> I looked at the git history a bit and I think this was just an oversight in [f7e28bf](https://github.com/NixOS/nixpkgs/commit/f7e28bf5d8181926e600a222cb70180519d09726). There is no reason not to run `pytestCheckPhase` in `installCheckPhase`. It even has a check to only add itself to `preDistPhases` when `installCheckPhase` is **not** set.

Thank you for the history lookup. I thought the design choice was to allow multiple test-related setup hooks to be used in the same package.

Cc: @FRidh @natsukium
