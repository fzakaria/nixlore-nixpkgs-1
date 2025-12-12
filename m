From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Fri, 12 Dec 2025 10:00:33 +0000
Message-ID: <376299.rc2613634623@nixpkgs.nixlore.dev>
In-Reply-To: <376299.rc2607884065@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.rc2607884065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r2613634623
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cup-docker/package.nix b/pkgs/by-name/cu/cup-docker/package.nix
> @@ -20,36 +20,37 @@ let
> [...]
> +    bunDeps = bun.fetchDeps {
> +      inherit (finalAttrs)
> +        pname
> +        version
> +        src
> +        sourceRoot
> +        ;
> +      hash = "sha256-CzQXdx2nLHHd9Fjiu4P5V5uFuhBkpzGyTBqhlLehtIw=";

> Your `tar` invocation _is_ reproducible. I'd bet the issue is that whatever you're feeding into tar (the result of calling `bun install ...`) is _not_ always the same thing.

It should be as it freezes the lockfile so I am a bit confused.
