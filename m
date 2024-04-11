From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubeswitch: fix broken package; add nixos module
Date: Thu, 11 Apr 2024 21:52:17 +0000
Message-ID: <288162.rc1561796492@nixpkgs.nixlore.dev>
In-Reply-To: <288162.rc1530439521@nixpkgs.nixlore.dev>
References: <288162@nixpkgs.nixlore.dev> <288162.rc1530439521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288162#discussion_r1561796492
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/kubeswitch.nix b/nixos/modules/programs/kubeswitch.nix
> @@ -0,0 +1,54 @@
> +{ config, pkgs, lib, ... }:
> +
> +with lib;

`nested with` can create issues in static analysis and can cause issues that are hard to diagnose. I'd recommend removing it.
