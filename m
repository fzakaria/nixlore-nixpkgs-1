From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.rendez and reunion: init at unstable-2025-04-20
Date: Tue, 29 Apr 2025 14:10:59 +0000
Message-ID: <401111.rc2066626433@nixpkgs.nixlore.dev>
In-Reply-To: <401111.rc2062661379@nixpkgs.nixlore.dev>
References: <401111@nixpkgs.nixlore.dev> <401111.rc2062661379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401111#discussion_r2066626433
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rendez/default.nix b/pkgs/development/python-modules/rendez/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  requests,
> +  stem,
> +  toml,
> +  unittestCheckHook,
> +}:
> +buildPythonPackage {
> +  pname = "rendez";
> +  version = "unstable-2025-04-20";

If you want to use upstream's releases, why not use them now?

- Switch to fetching `1.2.1`
- Apply any potentially necessary patches that made you go with unstable packaging
- Use `gitUpdater`
- For the next bump (automation won't submit this, so you'll have to check for updates and submit that yourself), drop the patches again

Or if you still want to go with unstable packaging right now, but switch to stable packaging for the next tag:

- Wait until you get pinged on a bump PR that says smth like `1.2.1-unstable-YYYY-MM-DD -> 1.3.0-unstable-YYYY-MM-DD`
- Tag that PR with `9.needs: human intervention`
- Ask for the PR to be turned into a draft by someone with the necessary permissions, so you can switch the package to the new stable version
- Open your own PR that switches it to stable, using the steps above
