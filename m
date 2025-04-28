From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Nixpkgs entrypoint lib, `<flake>.lib.nixpkgs.configure`, `(import <nixpkgs>).configure`
Date: Mon, 28 Apr 2025 06:36:23 +0000
Message-ID: <402298.rc2062976750@nixpkgs.nixlore.dev>
In-Reply-To: <402298.rc2062659919@nixpkgs.nixlore.dev>
References: <402298@nixpkgs.nixlore.dev> <402298.rc2062659919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402298#discussion_r2062976750
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/abs/default.nix b/pkgs/abs/default.nix

> How about `nixpkgs/`? Then we have a decent correspondence between this repo's components (including potentially as [libraries](https://github.com/NixOS/nixpkgs/pull/398332)) and their paths. Then only significant exception is that `pkgs/` isn't inside of `nixpkgs/` for historical reasons and convenience.

If we put this into `nixpkgs/`, then the CLI interface would become something like `nix-build nixpkgs -A static.pkgs`. Cool.

The nice thing is, that we could also add a "fake derivation" to `packages` for the flake, which would allow something like `nix build '.#nixpkgs.static.pkgs` - because the top-level package name "nixpkgs" is really not needed.
