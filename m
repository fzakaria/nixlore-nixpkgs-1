From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sat, 18 Nov 2023 03:45:52 +0000
Message-ID: <265783.rc1398058958@nixpkgs.nixlore.dev>
In-Reply-To: <265783@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1398058958
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden-directory-connector.nix b/nixos/modules/services/security/bitwarden-directory-connector.nix
> @@ -0,0 +1,327 @@
> [...]
> +            ${cfg.package}/bin/${cfg.binary_name} config directory 0
> +            ${cfg.package}/bin/${cfg.binary_name} config ldap.password --secretfile ${cfg.secrets.ldap}
> +          '';
> +
> +          ExecStart = "${cfg.package}/bin/${cfg.binary_name} sync";
> +
> +          ExecStartPost = pkgs.writeShellScript "bitwarden_directory_connector-cleanup" ''
> +            rm -f -- ${escapeShellArg cfg.directory}/data.json

```suggestion
            rm -f ${cfg.directory}/data.json
```
the module system should check if the type is correct
