From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Fri, 12 Dec 2025 10:12:54 +0000
Message-ID: <376299.rc2613671110@nixpkgs.nixlore.dev>
In-Reply-To: <376299.rc2607884065@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.rc2607884065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r2613671110
X-GitHub-Login: jfly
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

Try doing 2 failed builds (change the hash to something bogus to get them to fail) with `nix build github:Eveeifyeve/nixpkgs/bun-hooks#cup-docker --keep-failed`. You can then compare the results (for me, they're in `/nix/var/nix/builds`).

I just tried this locally, and I see some possibly relevant differences. They're both in tempdirs with different names (not sure if that matters), but they contain symlinks with absolute paths (which are different because of the different temp dirs). I suspect that's at least part of the issue.
