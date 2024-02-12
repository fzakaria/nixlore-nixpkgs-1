From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/minio: replace deprecated --config-dir with --certs-dir
Date: Mon, 12 Feb 2024 03:08:18 +0000
Message-ID: <288183.rc1485725560@nixpkgs.nixlore.dev>
In-Reply-To: <288183.patch.0b5a7681a821@nixpkgs.nixlore.dev>
References: <288183@nixpkgs.nixlore.dev> <288183.patch.0b5a7681a821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288183#discussion_r1485725560
X-GitHub-Login: mfrw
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

[I am new touchig module, and felt this name should be `certsDir` instead of `configDir` but now after this change, it feel that it might break anyone who would be overriding this.
Looking for guidance on:
-> Should we keep it as `configDir` ?
-> Is there a way for us to see if any package breaks with this change ?

Thanks.
