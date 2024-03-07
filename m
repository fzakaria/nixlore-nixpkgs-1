From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: Add proper escaping and support for more value types to plugin settings
Date: Thu, 07 Mar 2024 00:51:05 +0000
Message-ID: <286184.rc1515341123@nixpkgs.nixlore.dev>
In-Reply-To: <286184.patch.18703407f206@nixpkgs.nixlore.dev>
References: <286184@nixpkgs.nixlore.dev> <286184.patch.18703407f206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286184#discussion_r1515341123
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -399,7 +471,49 @@ in
> [...]
> +            default = null;
> +            example = [ "+vnd.dovecot.environment" ];
> +            description = "Sieve extensions to enable in global scripts";
> +            type = types.nullOr (types.listOf types.str);
> +          };
> +
> +          sieve_pipe_bin_dir = mkOption {
> +            default = sievePipeBinScriptDirectory;

```suggestion
            default = null;
```

This should be set as part of `config` if sieve.pipeBins is non-empty so it doesn't get silently overwritten.
