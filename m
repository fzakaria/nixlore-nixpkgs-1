From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages: fix eval and let ci check that it still evals
Date: Mon, 13 Oct 2025 12:19:21 +0000
Message-ID: <406555.rc2426182492@nixpkgs.nixlore.dev>
In-Reply-To: <406555.r3331394415@nixpkgs.nixlore.dev>
References: <406555@nixpkgs.nixlore.dev> <406555.r3331394415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406555#discussion_r2426182492
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/bistro/default.nix b/pkgs/development/ocaml-modules/bistro/default.nix
> @@ -48,6 +48,6 @@ buildDunePackage rec {
>      description = "Build and execute typed scientific workflows";
>      maintainers = [ lib.maintainers.vbgl ];
>      license = lib.licenses.gpl2;
> -    meta.broken = lib.versionAtLeast ppxlib.version "0.36";
> +    broken = lib.versionAtLeast ppxlib.version "0.36";

I think this should be in a separate commit, because it's very different from the other changes.
