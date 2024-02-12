From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/minio: replace deprecated --config-dir with --certs-dir
Date: Mon, 12 Feb 2024 21:04:34 +0000
Message-ID: <288183.rc1486771021@nixpkgs.nixlore.dev>
In-Reply-To: <288183.rc1485725560@nixpkgs.nixlore.dev>
References: <288183@nixpkgs.nixlore.dev> <288183.rc1485725560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288183#discussion_r1486771021
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/minio.nix b/nixos/modules/services/web-servers/minio.nix
> @@ -34,7 +34,7 @@ in
>        description = lib.mdDoc "The list of data directories or nodes for storing the objects. Use one path for regular operation and the minimum of 4 endpoints for Erasure Code mode.";
>      };
>  
> -    configDir = mkOption {
> +    certsDir = mkOption {

@mfrw I thik you can rename the option and use [`mkRenamedOptionModuleWith`](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20mkRenamedOptionModuleWith&type=code) to keep the old name but notify the user about the rename.
