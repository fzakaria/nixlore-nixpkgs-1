From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: move paperless-manage to proper systemPackage
Date: Mon, 27 Jan 2025 13:15:48 +0000
Message-ID: <367496.rc1930511454@nixpkgs.nixlore.dev>
In-Reply-To: <367496.rc1917293796@nixpkgs.nixlore.dev>
References: <367496@nixpkgs.nixlore.dev> <367496.rc1917293796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367496#discussion_r1930511454
X-GitHub-Login: SuperSandro2000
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

> Why don't we use systemd-run/run0 here? That is basically guaranteed to be available on every NixOS system.

Lets move this to another PR to keep the scope of this manageable. If this is true and works universally, we should migrate all similar wrappers to them.

---

It seems that run0 requires polkit which is not by default enabled on headless systems

```
 ➜ run0
Failed to execute /run/current-system/sw/bin/pkttyagent: No such file or directory
Failed to start transient service unit: Access denied
```

```
 ➜ systemd-run bash
Failed to execute /run/current-system/sw/bin/pkttyagent: No such file or directory
Failed to start transient service unit: Access denied
```
