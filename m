From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pyload: init module
Date: Fri, 19 Jan 2024 23:36:50 +0000
Message-ID: <276547.rc1460004201@nixpkgs.nixlore.dev>
In-Reply-To: <276547.rc1459918328@nixpkgs.nixlore.dev>
References: <276547@nixpkgs.nixlore.dev> <276547.rc1459918328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276547#discussion_r1460004201
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pyload.nix b/nixos/modules/services/networking/pyload.nix
> @@ -0,0 +1,145 @@
> [...]
> +        PYLOAD__WEBUI__PORT = builtins.toString cfg.port;
> +      };
> +
> +      serviceConfig = {
> +        ExecStart = "${lib.getExe cfg.package} ${lib.escapeShellArgs [
> +          "--userdir" userDir
> +          "--storagedir"  cfg.downloadDirectory
> +        ]}";

I just noticed that there is a function made to escape `Exec` lines for systemd services, so I should also use that instead.
Will update tomorrow.
