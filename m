From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.selectors2: drop
Date: Fri, 26 Jul 2024 20:10:03 +0000
Message-ID: <330024.rc1693546547@nixpkgs.nixlore.dev>
In-Reply-To: <330024.patch.27bffc8cc2a1@nixpkgs.nixlore.dev>
References: <330024@nixpkgs.nixlore.dev> <330024.patch.27bffc8cc2a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330024#discussion_r1693546547
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/selectors2/default.nix b/pkgs/development/python-modules/selectors2/default.nix
> @@ -20,18 +20,21 @@ buildPythonPackage rec {
> [...]
>  
>    checkPhase = ''
> +    runHook preCheck
> +
>      # https://github.com/NixOS/nixpkgs/pull/46186#issuecomment-419450064
>      # Trick to disable certain tests that depend on timing which
>      # will always fail on hydra
>      export TRAVIS=""

This can probably be set as `TRAVIS = "";` in the derivation to avoid overriding the phase.
