From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: accept `nix` directly
Date: Tue, 10 Jun 2025 23:03:42 +0000
Message-ID: <415662.rc2138900050@nixpkgs.nixlore.dev>
In-Reply-To: <415662.rc2138633710@nixpkgs.nixlore.dev>
References: <415662@nixpkgs.nixlore.dev> <415662.rc2138633710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415662#discussion_r2138900050
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -76,7 +76,12 @@ in
> [...]
>    requestReviews = pkgs.callPackage ./request-reviews { };
>    codeownersValidator = pkgs.callPackage ./codeowners-validator { };
> -  eval = pkgs.callPackage ./eval { };
> +
> +  # FIXME(lf-): this should probably test other nix implementations, that is,
> +  # nixVersions.latest and nixVersions.stable and lix.
> +  eval = pkgs.callPackage ./eval {
> +    nix = pkgs.nixVersions.stable;

done
