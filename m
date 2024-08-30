From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] canaille: init at 0.0.56, add module
Date: Fri, 30 Aug 2024 15:47:14 +0000
Message-ID: <333225.rc1738985899@nixpkgs.nixlore.dev>
In-Reply-To: <333225.rc1736704344@nixpkgs.nixlore.dev>
References: <333225@nixpkgs.nixlore.dev> <333225.rc1736704344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333225#discussion_r1738985899
X-GitHub-Login: erictapen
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

Not sure what you mean. [canaille requires `sentry-sdk[flask]`](https://gitlab.com/yaal/canaille/-/blob/main/pyproject.toml?ref_type=heads#L61).
