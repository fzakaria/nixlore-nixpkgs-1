From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifm: init at 4.0.2
Date: Mon, 22 Jul 2024 12:11:26 +0000
Message-ID: <328205.rc1686448243@nixpkgs.nixlore.dev>
In-Reply-To: <328205.rc1685799265@nixpkgs.nixlore.dev>
References: <328205@nixpkgs.nixlore.dev> <328205.rc1685799265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328205#discussion_r1686448243
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ifm.nix b/nixos/modules/services/web-apps/ifm.nix
> @@ -0,0 +1,75 @@
> [...]
> +      serviceConfig = {
> +        DynamicUser = true;
> +        User = "ifm";
> +        ExecStartPre = pkgs.writeShellScript "init-ifm" ''
> +          mkdir -p /tmp/ifm
> +          ln -s ${src} /tmp/ifm/index.php
> +        '';
> +        ExecStart = "${lib.getExe php} -S ${cfg.listenAddress}:${builtins.toString cfg.port} -t /tmp/ifm";

Woops, thought that was default to `true`, will set it, thanks
