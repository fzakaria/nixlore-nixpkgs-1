From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/nixos: remove `with lib;` part 4
Date: Wed, 28 Aug 2024 21:14:30 +0000
Message-ID: <335631.rc1735298344@nixpkgs.nixlore.dev>
In-Reply-To: <335631.patch.dee892a44602@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev> <335631.patch.dee892a44602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631#discussion_r1735298344
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/postgresql-wal-receiver.nix b/nixos/modules/services/backup/postgresql-wal-receiver.nix
> @@ -151,18 +148,18 @@ in {
> [...]
> -    systemd.tmpfiles.rules = mapAttrsToList (name: config: ''
> -      d ${escapeShellArg config.directory} 0750 postgres postgres - -
> +    systemd.tmpfiles.rules = lib.mapAttrsToList (name: config: ''
> +      d ${lib.escapeShellArg config.directory} 0750 postgres postgres - -
>      '') receivers;
>  
> -    systemd.services = with attrsets; mapAttrs' (name: config: nameValuePair "postgresql-wal-receiver-${name}" {
> +    systemd.services = with lib.attrsets; lib.mapAttrs' (name: config: lib.nameValuePair "postgresql-wal-receiver-${name}" {

is this `with` doing anything?
