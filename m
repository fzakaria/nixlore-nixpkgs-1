From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests: fix some eval errors and warnings
Date: Sat, 26 Apr 2025 15:53:13 +0000
Message-ID: <401553.rc2061412322@nixpkgs.nixlore.dev>
In-Reply-To: <401553.patch.0e2009336725@nixpkgs.nixlore.dev>
References: <401553@nixpkgs.nixlore.dev> <401553.patch.0e2009336725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401553#discussion_r2061412322
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vm-variant.nix b/nixos/tests/vm-variant.nix
> @@ -6,12 +6,13 @@ let
>    evalConfig = import ../lib/eval-config.nix;
>  
>    nixos = evalConfig {
> +    system = pkgs.stdenv.hostPlatform.system;

Is this really needed?
