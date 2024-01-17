From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mail/dovecot2: re-introduce extra settings and rename `sieveScripts`
Date: Wed, 17 Jan 2024 02:43:44 +0000
Message-ID: <281001.rc1454398638@nixpkgs.nixlore.dev>
In-Reply-To: <281001.rc1452880515@nixpkgs.nixlore.dev>
References: <281001@nixpkgs.nixlore.dev> <281001.rc1452880515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281001#discussion_r1454398638
X-GitHub-Login: RaitoBezarius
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

I think what we can do is to assert for the presence of those options inside the `extraConfig` string and err out if so to let people remediate to it or not.
