From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains: Add Minecraft plugins
Date: Wed, 13 Dec 2023 22:05:42 +0000
Message-ID: <274006.c1854772495@nixpkgs.nixlore.dev>
In-Reply-To: <274006@nixpkgs.nixlore.dev>
References: <274006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274006#issuecomment-1854772495
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR itself looks fine, the `.zip`s contain no binaries, so nothing needs patching.
I think the reason that it's building the system version instead of the nixpkgs version is that you're building with non-flakes without modifying `$NIX_PATH`. I recommend you skip learning about `$NIX_PATH` and go straight to flakes (the basics are easy, just do `nix build /path/to/nixpkgs/tree#package` to build).
The `pkgs.jetbrains.plugins.addPlugins pkgs.jetbrains.idea-community [ "minecraft-development" ]` is the kind of thing that would go in your `/etc/nixos/configuration.nix`, for testing you would want something like `nix build --expr 'let pkgs = import ./. {}; in pkgs.jetbrains.plugins.addPlugins pkgs.jetbrains.idea-community [ "minecraft-development" ]' --impure`. If the result of that does everything you expect, then I'm happy to approve the PR.
