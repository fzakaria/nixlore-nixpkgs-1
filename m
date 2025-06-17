From: "jessie-ross" <jessie-ross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] command-not-found: disable by default, simplify, document
Date: Tue, 17 Jun 2025 04:05:59 +0000
Message-ID: <416425.rc2151274491@nixpkgs.nixlore.dev>
In-Reply-To: <416425.rc2149876817@nixpkgs.nixlore.dev>
References: <416425@nixpkgs.nixlore.dev> <416425.rc2149876817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416425#discussion_r2151274491
X-GitHub-Login: jessie-ross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/command-not-found/command-not-found.nix b/nixos/modules/programs/command-not-found/command-not-found.nix
> @@ -33,10 +33,16 @@ in
>  
>      enable = lib.mkOption {
>        type = lib.types.bool;
> -      default = true;
> +      default = false;

> Though, there is no guarantee that this will catch all systems using a flake.

IMO the consistency of just disabling is better, otherwise there is a more complicated bug for those flake systems where this falls through.
