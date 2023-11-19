From: "Silver-Golden" <Silver-Golden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sun, 19 Nov 2023 00:16:23 +0000
Message-ID: <265783.rc1398292955@nixpkgs.nixlore.dev>
In-Reply-To: <265783.rc1398058958@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.rc1398058958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1398292955
X-GitHub-Login: Silver-Golden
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

Done
