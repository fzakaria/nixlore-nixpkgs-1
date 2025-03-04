From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rundeck: init
Date: Tue, 04 Mar 2025 16:32:16 +0000
Message-ID: <375846.rc1979812576@nixpkgs.nixlore.dev>
In-Reply-To: <375846.patch.ea9083e1572b@nixpkgs.nixlore.dev>
References: <375846@nixpkgs.nixlore.dev> <375846.patch.ea9083e1572b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375846#discussion_r1979812576
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rundeck.nix b/nixos/modules/services/web-apps/rundeck.nix
> @@ -0,0 +1,550 @@
> [...]
> +      serviceConfig = {
> +        User = cfg.user;
> +        Group = cfg.group;
> +        ExecStart = toString (
> +          pkgs.writeShellScript "start-rundeck" ''
> +            # Generate UUID
> +            UUID_FILE="${cfg.dataDir}/.uuid"
> +            if [ -z "${cfg.serverUUID}" ] && [ ! -f "$UUID_FILE" ]; then

The nix condition should be handled on nix level. No need to push that down to bash
