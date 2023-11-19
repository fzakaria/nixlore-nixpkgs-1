From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sun, 19 Nov 2023 07:09:48 +0000
Message-ID: <265783.rc1398336733@nixpkgs.nixlore.dev>
In-Reply-To: <265783.rc1398335192@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.rc1398335192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1398336733
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden-directory-connector.nix b/nixos/modules/services/security/bitwarden-directory-connector.nix
> @@ -0,0 +1,304 @@
> [...]
> +            ${lib.getExe cfg.package} config ldap.password --secretfile ${cfg.secrets.ldap}
> +          '';
> +
> +          ExecStart = "${lib.getExe cfg.package} sync";
> +
> +          ExecStartPost = pkgs.writeShellScript "bitwarden_directory_connector-cleanup" ''
> +            rm -f ${escapeShellArg cfg.directory}/data.json
> +          '';

It might also be a good idea to `set -eo pipefail` at the top of the shell script, which will make it stop at the first failing command.
