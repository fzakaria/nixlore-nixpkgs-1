From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc: add `treefmt` reference for functions & options
Date: Fri, 30 May 2025 23:42:02 +0000
Message-ID: <408871.rc2116867448@nixpkgs.nixlore.dev>
In-Reply-To: <408871.patch.4539ddc489af@nixpkgs.nixlore.dev>
References: <408871@nixpkgs.nixlore.dev> <408871.patch.4539ddc489af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408871#discussion_r2116867448
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/treefmt/functions-doc.nix b/pkgs/by-name/tr/treefmt/functions-doc.nix
> @@ -0,0 +1,57 @@
> [...]
> +  writers,
> +  nixdoc,
> +  runCommand,
> +  treefmt,
> +}:
> +let
> +  root = toString ./.;
> +  revision = lib.trivial.revisionWithDefault "master";

@philiptaron have I stumbled on the same footgun that you solved in https://github.com/NixOS/nixpkgs/pull/330915 ?

This build is a new transitive dependency of nixpkgs-manual as of this PR.
