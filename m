From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.emacs-daemon: migrate to runTest
Date: Sat, 29 Mar 2025 12:35:22 +0000
Message-ID: <394008.rc2019788583@nixpkgs.nixlore.dev>
In-Reply-To: <394008.patch.71d746b1fd82@nixpkgs.nixlore.dev>
References: <394008@nixpkgs.nixlore.dev> <394008.patch.71d746b1fd82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394008#discussion_r2019788583
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/emacs-daemon.nix b/nixos/tests/emacs-daemon.nix
> @@ -1,52 +1,48 @@
> [...]
> -    name = "emacs-daemon";
> -    meta = with pkgs.lib.maintainers; {
> -      maintainers = [ ];
> -    };
> +{ lib, ... }:
> +{
> +  name = "emacs-daemon";
> +  meta.maintainers = lib.teams.emacs.members;

@jian-lin @AndersonTorres I hope you don't mind I added your team as maintainers.
