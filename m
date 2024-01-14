From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mail/dovecot2: re-introduce extra settings and rename `sieveScripts`
Date: Sun, 14 Jan 2024 23:28:20 +0000
Message-ID: <281001.rc1451824343@nixpkgs.nixlore.dev>
In-Reply-To: <281001.patch.3cb78237388c@nixpkgs.nixlore.dev>
References: <281001@nixpkgs.nixlore.dev> <281001.patch.3cb78237388c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281001#discussion_r1451824343
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -116,33 +133,12 @@ let
> [...]
> -        sieve_pipe_bin_dir = ${pkgs.linkFarm "sieve-pipe-bins" (map (el: {
> -          name = builtins.unsafeDiscardStringContext (baseNameOf el);
> -          path = el;
> -        })
> -        cfg.sieve.pipeBins)}
> -    '')
> -    ''
> +        ${concatStringsSep "\n" (mapAttrsToList (key: value: "${key} = ${value}") cfg.pluginSettings)}

```suggestion
      ${concatStringsSep "\n" (mapAttrsToList (key: value: "  ${key} = ${value}") cfg.pluginSettings)}
```

This should make indentation correct in the output file
