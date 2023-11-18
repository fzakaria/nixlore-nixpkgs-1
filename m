From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sat, 18 Nov 2023 03:50:29 +0000
Message-ID: <265783.rc1398061210@nixpkgs.nixlore.dev>
In-Reply-To: <265783@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1398061210
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden-directory-connector.nix b/nixos/modules/services/security/bitwarden-directory-connector.nix
> @@ -0,0 +1,327 @@
> [...]
> +          ExecStartPre = pkgs.writeShellScript "bitwarden_directory_connector-config" ''
> +            # create the config file
> +            ${cfg.package}/bin/${cfg.binary_name} data-file
> +            touch -- ${escapeShellArg cfg.directory}/data.json.tmp
> +            chmod 600 ${escapeShellArg cfg.directory}/data.json
> +            chmod 600 -- ${escapeShellArg cfg.directory}/data.json.tmp
> +
> +            ${cfg.package}/bin/${cfg.binary_name} config server ${cfg.domain}

```suggestion
            ${lib.getExe cfg.package} data-file
            touch -- ${cfg.directory}/data.json.tmp
            chmod 600 ${cfg.directory}/data.json
            chmod 600 -- ${cfg.directory}/data.json.tmp

            ${lib.getExe cfg.package} config server ${cfg.domain}
```
this leaves a very very short time frame where the file might have other permissions. We should set umask correct to make sure the chmod is not necessary.
