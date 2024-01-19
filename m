From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pyload: init module
Date: Fri, 19 Jan 2024 23:19:59 +0000
Message-ID: <276547.rc1459982375@nixpkgs.nixlore.dev>
In-Reply-To: <276547.rc1459918328@nixpkgs.nixlore.dev>
References: <276547@nixpkgs.nixlore.dev> <276547.rc1459918328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276547#discussion_r1459982375
X-GitHub-Login: h7x4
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

Maybe get rid of the double space on `--storagedir` while you're at it
