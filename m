From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] canaille: init at 0.0.56, add module
Date: Fri, 30 Aug 2024 15:42:42 +0000
Message-ID: <333225.rc1738973414@nixpkgs.nixlore.dev>
In-Reply-To: <333225.rc1736704344@nixpkgs.nixlore.dev>
References: <333225@nixpkgs.nixlore.dev> <333225.rc1736704344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333225#discussion_r1738973414
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/canaille/package.nix b/pkgs/by-name/ca/canaille/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +  nixosTests,
> +}:
> +
> +let
> +  python = python3.override {
> +    packageOverrides = final: prev: {
> +      sentry-sdk = prev.sentry-sdk.overridePythonAttrs (old: {
> +        dependencies = old.dependencies ++ prev.sentry-sdk.optional-dependencies.flask;

But then that should be added to the package that requires sentry-sdk[flask] instead.
