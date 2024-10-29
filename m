From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: add environmentFile option
Date: Tue, 29 Oct 2024 21:32:11 +0000
Message-ID: <350944.rc1821557779@nixpkgs.nixlore.dev>
In-Reply-To: <350944.patch.d581c42d5d55@nixpkgs.nixlore.dev>
References: <350944@nixpkgs.nixlore.dev> <350944.patch.d581c42d5d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350944#discussion_r1821557779
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -34,9 +34,14 @@ let
> [...]
> +  manage = let
> +    maybeSourceSecretsFile = if cfg.secretsFile != null
> +      then "source ${cfg.secretsFile}"
> +      else "";
> +  in pkgs.writeShellScript "manage" ''
>      set -o allexport # Export the following env vars
>      ${lib.toShellVars env}
> +    ${maybeSourceSecretsFile}

```suggestion
  manage = pkgs.writeShellScript "manage" ''
    set -o allexport # Export the following env vars
    ${lib.toShellVars env}
    ${lib.optionalString (cfg.secretsFile != null) "source ${cfg.secretsFile}"}
```
