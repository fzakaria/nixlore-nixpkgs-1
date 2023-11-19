From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sun, 19 Nov 2023 06:58:24 +0000
Message-ID: <265783.rc1398335192@nixpkgs.nixlore.dev>
In-Reply-To: <265783.r1738544963@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.r1738544963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1398335192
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

This won't get run if there's an error in `ExecStartPre` or `ExecStart`, which is exactly what you don't want.

I would combine all three into a single `ExecStart` script, and add something like this at the top:
```bash
cleanup() {
  rm -f ${escapeShellArg cfg.directory}/data.json{,.tmp}
}
trap cleanup EXIT
```
That will make sure the files are removed before bash finishes, no matter how the control flow goes. (Also, it covers the `.tmp` file as well.)
