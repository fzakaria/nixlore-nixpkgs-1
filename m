From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild: fix issues when using `--target-host`
Date: Thu, 04 Jan 2024 16:07:40 +0000
Message-ID: <277642.rc1441951645@nixpkgs.nixlore.dev>
In-Reply-To: <277642.patch.b09de27cd651@nixpkgs.nixlore.dev>
References: <277642@nixpkgs.nixlore.dev> <277642.patch.b09de27cd651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277642#discussion_r1441951645
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-rebuild-target-host.nix b/nixos/tests/nixos-rebuild-target-host.nix
> @@ -0,0 +1,96 @@
> +import ./make-test-python.nix ({ pkgs, ... }: let
> +  inherit (import ./ssh-keys.nix pkgs) snakeOilPrivateKey snakeOilPublicKey;
> +
> +  deployerAddress = "192.168.0.1";
> +  targetAddress = "192.168.0.2";

You could get this from the `nodes` module argument instead.
It's available at the root of the test, as well as in the individual configs, and as an argument to `testScript`.
Not sure if `make-test-python.nix` exposes module functionality though. Maybe switch from `handleTest` to `runTest` if you want to keep using a near-top-level `let`?
