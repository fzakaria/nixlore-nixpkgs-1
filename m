From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xppen_{3,4}: init at {3.4.9-240607,4.0.7-250117}; nixos/xppen: init
Date: Thu, 20 Feb 2025 16:00:42 +0000
Message-ID: <351647.rc1963864971@nixpkgs.nixlore.dev>
In-Reply-To: <351647.patch.c29545ba8db9@nixpkgs.nixlore.dev>
References: <351647@nixpkgs.nixlore.dev> <351647.patch.c29545ba8db9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351647#discussion_r1963864971
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/xppen.nix b/nixos/modules/programs/xppen.nix
> @@ -0,0 +1,53 @@
> [...]
> +    systemd.services.xppen-create-config-dir = {
> +      restartTriggers = [ cfg.package ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        Type = "oneshot";
> +        TimeoutSec = 60;
> +        ExecStart = pkgs.writeScript "xppen-create-config-dir" ''
> +          #!${pkgs.bash}/bin/bash

```suggestion
        ExecStart = pkgs.writeShellScript "xppen-create-config-dir" ''
```
