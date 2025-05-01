From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stestrCheckHook: init
Date: Thu, 01 May 2025 21:58:50 +0000
Message-ID: <403456.rc2070859419@nixpkgs.nixlore.dev>
In-Reply-To: <403456.patch.8d6beb23f0f1@nixpkgs.nixlore.dev>
References: <403456@nixpkgs.nixlore.dev> <403456.patch.8d6beb23f0f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403456#discussion_r2070859419
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/stestr-check-hook.sh b/pkgs/development/interpreters/python/hooks/stestr-check-hook.sh
> @@ -0,0 +1,19 @@
> [...]
> +
> +echo "Sourcing stestr-check-hook"
> +
> +stestrCheckPhase() {
> +    echo "Executing stestrCheckPhase"
> +    runHook preCheck
> +
> +    @pythonCheckInterpreter@ -m stestr run

Can we also add an option to exclude specific tests? This is an example https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/python-heatclient/default.nix#L70-L73
