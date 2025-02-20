From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/syncthing: define and handle encryptionPassword option
Date: Thu, 20 Feb 2025 23:48:31 +0000
Message-ID: <383442.rc1964509347@nixpkgs.nixlore.dev>
In-Reply-To: <383442.patch.1b7b89c4efc7@nixpkgs.nixlore.dev>
References: <383442@nixpkgs.nixlore.dev> <383442.patch.1b7b89c4efc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383442#discussion_r1964509347
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -103,9 +108,71 @@ let
> [...]
> -        (map (new_cfg: ''
> -          curl -d ${lib.escapeShellArg (builtins.toJSON new_cfg)} -X POST ${s.baseAddress}
> -        ''))
> +        (map (new_cfg:
> +          let
> +            jsonPreSecretsFile = pkgs.writeTextFile {
> +              name = "${conf_type}-${new_cfg.id}-conf-pre-secrets.json";
> +              text = lib.traceVal (builtins.toJSON new_cfg);

```suggestion
              text = builtins.toJSON new_cfg;
```
