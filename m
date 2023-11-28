From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add "Organizing packages with callPackage" chapter
Date: Tue, 28 Nov 2023 21:01:22 +0000
Message-ID: <270696.rc1408415449@nixpkgs.nixlore.dev>
In-Reply-To: <270696.patch.9edc010c01b9@nixpkgs.nixlore.dev>
References: <270696@nixpkgs.nixlore.dev> <270696.patch.9edc010c01b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270696#discussion_r1408415449
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/organizing.chapter.md b/doc/using/organizing.chapter.md
> @@ -0,0 +1,76 @@
> [...]
> +# The `rec` keyword is generally discouraged; read on for more.
> +rec {
> +  my-cool-library = pkgs.callPackage ./my-cool-library.nix { };
> +  my-cool-program = pkgs.callPackage ./my-cool-program.nix { inherit my-cool-library; };
> +}
> +```
> +
> +This quickly becomes frustrating, so Nixpkgs provides a tool to extend `callPackage` with custom packages, [`lib.mkScope`](#function-library-lib.customisation.makeScope). We can rewrite the previous example with `mkScope` like this, replacing `pkgs.callPackage` with `self.callPackage`:

It would be nice to define what a scope is here.
