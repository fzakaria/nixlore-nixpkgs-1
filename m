From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portmaster: init at 1.6.18; nixos/portmaster: init module
Date: Tue, 13 Aug 2024 08:59:03 +0000
Message-ID: <264454.rc1714930711@nixpkgs.nixlore.dev>
In-Reply-To: <264454.patch.6aafa6983ba5@nixpkgs.nixlore.dev>
References: <264454@nixpkgs.nixlore.dev> <264454.patch.6aafa6983ba5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264454#discussion_r1714930711
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/portmaster.nix b/nixos/modules/services/networking/portmaster.nix
> @@ -0,0 +1,122 @@
> [...]
> +
> +      script =
> +        "${pkgs.portmaster}/bin/portmaster-core"
> +        + " --data \"${cfg.dataDir}\""
> +        + optionalString cfg.devmode.enable " -devmode";
> +
> +      postStop =
> +        "${pkgs.portmaster}/bin/portmaster-start" + " --data \"${cfg.dataDir}\"" + " recover-iptables";

```suggestion
        lib.getExe' pkgs.portmaster "portmaster-start" + " --data \"${cfg.dataDir}\"" + " recover-iptables";
```
