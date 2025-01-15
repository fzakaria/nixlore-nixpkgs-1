From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: move paperless-manage to proper systemPackage
Date: Wed, 15 Jan 2025 20:28:20 +0000
Message-ID: <367496.rc1917293796@nixpkgs.nixlore.dev>
In-Reply-To: <367496.patch.36a3c6c11df8@nixpkgs.nixlore.dev>
References: <367496@nixpkgs.nixlore.dev> <367496.patch.36a3c6c11df8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367496#discussion_r1917293796
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -32,11 +32,17 @@ let
> [...]
>      ${lib.toShellVars env}
>      ${lib.optionalString (cfg.environmentFile != null) "source ${cfg.environmentFile}"}
> -    exec ${cfg.package}/bin/paperless-ngx "$@"
> +
> +    cd ${cfg.dataDir}
> +    sudo=exec
> +    if [[ "$USER" != ${cfg.user} ]]; then
> +      ${if config.security.sudo.enable then "sudo='exec /run/wrappers/bin/sudo -u ${cfg.user} -E'" else "echo 'Aborting, paperless-manage must be run as ${cfg.user}!'; exit 2"}

```suggestion
      ${if config.security.sudo.enable
        then "sudo='exec /run/wrappers/bin/sudo -u ${cfg.user} -E'"
        else ">&2 echo 'Aborting, paperless-manage must be run as user `${cfg.user}`!'; exit 2"}
```
- Break up overlong line
- Print to stderr
- `must be run as` -> `must be run as user`
