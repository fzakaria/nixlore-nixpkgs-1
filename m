From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/crowdsec: init
Date: Sat, 08 Mar 2025 17:58:22 +0000
Message-ID: <387625.rc1986125716@nixpkgs.nixlore.dev>
In-Reply-To: <387625.patch.f3e14e4cc453@nixpkgs.nixlore.dev>
References: <387625@nixpkgs.nixlore.dev> <387625.patch.f3e14e4cc453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387625#discussion_r1986125716
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,867 @@
> [...]
> +          file: "L+ ${notificationsDir}/${builtins.baseNameOf file} - - - - ${file}"
> +        ) localNotificationsMap)
> +      );
> +
> +      users.users.${cfg.user} = {
> +        name = lib.mkDefault cfg.user;
> +        description = lib.mkDefault "CrowdSec service user";
> +        isSystemUser = lib.mkDefault true;

```suggestion
        name = cfg.user;
        description = lib.mkDefault "CrowdSec service user";
        isSystemUser = true;
```
