From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests: fix some eval errors and warnings
Date: Mon, 05 May 2025 05:32:35 +0000
Message-ID: <401553.rc2072861370@nixpkgs.nixlore.dev>
In-Reply-To: <401553.rc2061412322@nixpkgs.nixlore.dev>
References: <401553@nixpkgs.nixlore.dev> <401553.rc2061412322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401553#discussion_r2072861370
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vm-variant.nix b/nixos/tests/vm-variant.nix
> @@ -6,12 +6,13 @@ let
>    evalConfig = import ../lib/eval-config.nix;
>  
>    nixos = evalConfig {
> +    system = pkgs.stdenv.hostPlatform.system;

Should be set to `null` like in #404284
