From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mail/dovecot2: re-introduce extra settings and rename `sieveScripts`
Date: Thu, 25 Jan 2024 01:48:03 +0000
Message-ID: <281001.rc1465748479@nixpkgs.nixlore.dev>
In-Reply-To: <281001.patch.3cb78237388c@nixpkgs.nixlore.dev>
References: <281001@nixpkgs.nixlore.dev> <281001.patch.3cb78237388c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281001#discussion_r1465748479
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -4,14 +4,67 @@ let
>    inherit (lib) any attrValues concatMapStringsSep concatStrings
>      concatStringsSep flatten imap1 isList literalExpression mapAttrsToList
>      mkEnableOption mkIf mkOption mkRemovedOptionModule optional optionalAttrs
> -    optionalString singleton types;
> +    optionalString singleton types mkRenamedOptionModule nameValuePair
> +    mapAttrs' listToAttrs match filter;

lib.match doesn't seem to exist, not in master nor this commit.

```
% nix eval 'github:RaitoBezarius/nixpkgs/new-sieve-dovecot-api#lib.match'
error: flake 'github:RaitoBezarius/nixpkgs/new-sieve-dovecot-api' does not provide attribute 'packages.x86_64-linux.lib.match', 'legacyPackages.x86_64-linux.lib.match' or 'lib.match'
       Did you mean path?
```
