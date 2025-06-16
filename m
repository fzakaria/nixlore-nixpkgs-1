From: "jessie-ross" <jessie-ross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] command-not-found: disable by default, simplify, document
Date: Mon, 16 Jun 2025 12:18:32 +0000
Message-ID: <416425.rc2149876817@nixpkgs.nixlore.dev>
In-Reply-To: <416425.patch.0309303c7ee9@nixpkgs.nixlore.dev>
References: <416425@nixpkgs.nixlore.dev> <416425.patch.0309303c7ee9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416425#discussion_r2149876817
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

Alternatives to disabling for all cases:
- Detect use of flakes and disable if flakes are used.
- Only disable by default for `systemState >= 25.11`.
