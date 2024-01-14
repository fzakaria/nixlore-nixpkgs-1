From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mail/dovecot2: re-introduce extra settings and rename `sieveScripts`
Date: Sun, 14 Jan 2024 20:49:21 +0000
Message-ID: <281001.rc1451800903@nixpkgs.nixlore.dev>
In-Reply-To: <281001.rc1451799279@nixpkgs.nixlore.dev>
References: <281001@nixpkgs.nixlore.dev> <281001.rc1451799279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281001#discussion_r1451800903
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -118,9 +110,11 @@ let
>  
>      ''
>        plugin {
> +        ${concatStringsSep "\n" (mapAttrsToList (to: from: "sieve_${to} = ${stateDir}/sieve/${to}") cfg.sieve.scripts)}
>          sieve_plugins = ${concatStringsSep " " cfg.sieve.plugins}
>          sieve_extensions = ${concatStringsSep " " (map (el: "+${el}") cfg.sieve.extensions)}
>          sieve_global_extensions = ${concatStringsSep " " (map (el: "+${el}") cfg.sieve.globalExtensions)}

No, I'm talking about just setting `extraPluginSettings.sieve_plugins = "..."` in this module instead of putting it directly into the final config string. It shouldn't have significant (if any) impact on migration.
