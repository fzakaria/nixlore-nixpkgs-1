From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd: fewer empty lines in generated config
Date: Fri, 19 Sep 2025 13:46:47 +0000
Message-ID: <392527.rc2362953464@nixpkgs.nixlore.dev>
In-Reply-To: <392527.patch.7ebfdde615d6@nixpkgs.nixlore.dev>
References: <392527@nixpkgs.nixlore.dev> <392527.patch.7ebfdde615d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392527#discussion_r2362953464
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
> @@ -339,37 +339,37 @@ in
> [...]
> -      ${lib.optionalString (cfg.forwardX11 != null)
> -        "ForwardX11 ${if cfg.forwardX11 then "yes" else "no"}"
> -      }
> -
> -      ${lib.optionalString (
> +      ''
> +      ++ [
> +        ''GlobalKnownHostsFile ${builtins.concatStringsSep " " knownHostsFiles}''

```suggestion
        "GlobalKnownHostsFile ${builtins.concatStringsSep " " knownHostsFiles}"
```
