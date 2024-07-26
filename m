From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nginx-sso: allow using file-based secrets
Date: Fri, 26 Jul 2024 22:05:12 +0000
Message-ID: <325838.rc1693641911@nixpkgs.nixlore.dev>
In-Reply-To: <325838.patch.415acef9c908@nixpkgs.nixlore.dev>
References: <325838@nixpkgs.nixlore.dev> <325838.patch.415acef9c908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325838#discussion_r1693641911
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/nginx-sso.nix b/nixos/modules/services/security/nginx-sso.nix
> @@ -47,14 +51,34 @@ in {
> [...]
> +          # Relies on YAML being a superset of JSON
> +          ${utils.genJqSecretsReplacementSnippet cfg.configuration configPath}
> +
> +          # Fix permissions
> +          chown nginx-sso:nginx-sso ${configPath}
> +          chmod 0600 ${configPath}
> +        ''
> +        }'';

```suggestion
        ExecStartPre = pkgs.writeShellScript "merge-nginx-sso-config" ''
          rm -f '${configPath}'
          # Relies on YAML being a superset of JSON
          ${utils.genJqSecretsReplacementSnippet cfg.configuration configPath}
          # Fix permissions
          chown nginx-sso:nginx-sso ${configPath}
          chmod 0600 ${configPath}
        '';
```
Fixing permissions afterwards leaves us with a race condition where the permissions are not correct.
