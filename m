From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openafsServer: automatic extraction of authentication keys from Kerberos 5 service keytab
Date: Tue, 15 Oct 2024 11:39:03 +0000
Message-ID: <337101.rc1801000862@nixpkgs.nixlore.dev>
In-Reply-To: <337101.patch.b7338be07ab2@nixpkgs.nixlore.dev>
References: <337101@nixpkgs.nixlore.dev> <337101.patch.b7338be07ab2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337101#discussion_r1801000862
X-GitHub-Login: spacefrogg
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

The Kerberos realm should be the configured default realm `security.krb5.settings.libdefaults.default_realm` and not assume that the AFS cell runs in its own realm.
