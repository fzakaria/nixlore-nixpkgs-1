From: "oliviacrain" <oliviacrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] spotify-cli: init at 0.3.12
Date: Mon, 29 Jan 2024 19:09:17 +0000
Message-ID: <284327.rc1470075650@nixpkgs.nixlore.dev>
In-Reply-To: <284327.rc1468919267@nixpkgs.nixlore.dev>
References: <284327@nixpkgs.nixlore.dev> <284327.rc1468919267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284327#discussion_r1470075650
X-GitHub-Login: oliviacrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotify-cli/package.nix b/pkgs/by-name/sp/spotify-cli/package.nix
> @@ -0,0 +1,33 @@
> +{ lib, python3Packages, fetchFromGitHub, buildPythonApplication }:
> +
> +buildPythonApplication rec {

So, small error in my suggestion: It's preferred to use `python3Packages` instead of `python3.pkgs` for [buggy splicing reasons][splice] that I don't quite grasp. Updated suggestion:

```suggestion
{ lib, python3Packages, fetchFromGitHub }:

python3Packages.buildPythonApplication rec {
```

As for your questions: I'm fairly confident in what I'm saying, but I'll lay out my reasoning so you can double-check it! Always happy to clarify, it helps us both learn.

Definitionally, the `python3Packages` set is going to contain whatever packages we `callPackage` on in `pkgs/top-level/python-packages.nix`. Implementing my suggestion does not put the package under the `python3Packages` namespace. It simply removes the requirement to override the `buildPythonApplication` input in `pkgs/top-level/all-packages.nix`.

Since we'd no longer need that override, we can remove the `spotify-cli` entry in `pkgs/top-level/all-packages.nix`. This is possible because `pkgs/by-name` packages are called automatically by `pkgs/top-level/by-name-overlay.nix` and added to the complete package set in `pkgs/top-level/stage.nix`. I'd recommend checking out the [relevant RFC's "Semantics" section (and the RFC as a whole, tbh)][rfc] and [the implementation commit][p1-pr] if you're interested in diving deeper. 

The `pkgs/by-name` hierarchy is fairly new (see #258650). The [requirement for new packages to be located there when possible][new] is about three weeks old. If `spotify-cli-linux` were added today, it would belong in that hierarchy. We can double check that by seeing [`spotify-cli-linux` has been moved to the new hierarchy in the draft mass migration branch][mass] (albeit under a bit of a weird path, probably for testing reasons).

Hope that helps!

[splice]:https://github.com/NixOS/nixpkgs/issues/211340
[new]:https://discourse.nixos.org/t/ci-will-soon-enforce-pkgs-by-name-for-new-packages/38098
[mass]:https://github.com/nixpkgs-architecture/nixpkgs/blob/3a73796bf2edb1dc026257da827678117ee7af57/pkgs/unit/sp/spotify-cli-linux/pkg-fun.nix
[rfc]:https://github.com/NixOS/rfcs/blob/master/rfcs/0140-simple-package-paths.md#semantics
[p1-pr]:https://github.com/NixOS/nixpkgs/commit/f6467c357419d70d8f32816fe68b9bde6278f8b0
