From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/librenms: Add documentation and an option for syslog
Date: Sun, 25 May 2025 08:57:01 +0000
Message-ID: <410533.rc2106133329@nixpkgs.nixlore.dev>
In-Reply-To: <410533.patch.2006b1345cad@nixpkgs.nixlore.dev>
References: <410533@nixpkgs.nixlore.dev> <410533.patch.2006b1345cad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410533#discussion_r2106133329
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/librenms.nix b/nixos/modules/services/monitoring/librenms.nix
> @@ -43,6 +43,15 @@ let
> [...]
>  
> +  libreNMSSyslogWrapper = pkgs.writeShellScriptBin "librenms-syslog" ''
> +    cd ${pkgs.librenms}
> +    sudo=exec
> +    if [[ "$USER" != ${cfg.user} ]]; then
> +      sudo='exec /run/wrappers/bin/sudo -u ${cfg.user}'
> +    fi
> +    $sudo ${package.phpPackage}/bin/php ${package}/syslog.php "$@"

the sudo step here seems a bit weird, not sure why the binary is not just run as the required user?
