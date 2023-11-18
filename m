From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sat, 18 Nov 2023 06:07:37 +0000
Message-ID: <265783.rc1398104094@nixpkgs.nixlore.dev>
In-Reply-To: <265783.rc1398061210@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.rc1398061210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1398104094
X-GitHub-Login: tejing1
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

A quick test shows the program creates the data.json file with owner-only permissions, presumably by setting its own umask. So it's actually fine as is.
