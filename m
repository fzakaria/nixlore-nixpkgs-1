From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openafsServer: automatic extraction of authentication keys from Kerberos 5 service keytab
Date: Wed, 13 Nov 2024 13:06:47 +0000
Message-ID: <337101.rc1840239367@nixpkgs.nixlore.dev>
In-Reply-To: <337101.rc1801000862@nixpkgs.nixlore.dev>
References: <337101@nixpkgs.nixlore.dev> <337101.rc1801000862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337101#discussion_r1840239367
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/openafs/server.nix b/nixos/modules/services/network-filesystems/openafs/server.nix
> @@ -101,6 +163,39 @@ in {
>          description = "Definition of all cell-local database server machines.";
>        };
>  
> +      authentication = {
> +        principal = mkOption {
> +          default = "afs/${cfg.cellName}@${lib.toUpper cfg.cellName}";

Thank you, I also took the liberty of redefining the option definition to be more fool-proof in case of refactoring of the Kerberos module
