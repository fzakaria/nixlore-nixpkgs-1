From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mail/dovecot2: re-introduce extra settings and rename `sieveScripts`
Date: Tue, 16 Jan 2024 03:02:41 +0000
Message-ID: <281001.rc1452880515@nixpkgs.nixlore.dev>
In-Reply-To: <281001.patch.3cb78237388c@nixpkgs.nixlore.dev>
References: <281001@nixpkgs.nixlore.dev> <281001.patch.3cb78237388c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281001#discussion_r1452880515
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -501,6 +517,13 @@ in
>          ++ optional (cfg.sieve.pipeBins != []) "sieve_extprograms";
>  
>        sieve.globalExtensions = optional (cfg.sieve.pipeBins != []) "vnd.dovecot.pipe";
> +
> +      pluginSettings = lib.mapAttrs (n: lib.mkDefault) ({
> +        sieve_plugins = concatStringsSep " "cfg.sieve.plugins;
> +        sieve_extensions = concatStringsSep " " (map (el: "+${el}") cfg.sieve.extensions);
> +        sieve_global_extensions = concatStringsSep " " (map (el: "+${el}") cfg.sieve.globalExtensions);

By setting empty extensions and plugins, subsequent definitions of extensions and plugins done in `extraConfig` won't get picked up. You're basically breaking existing configs that were completely done in `extraConfig` before.

It broke my config and I had a hard time figuring out this was caused by the previous PR. This behavior change needs at least release notes but better not render these options at all if not defined explicitly.
