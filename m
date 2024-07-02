From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ddns-updater: Add module and update script
Date: Tue, 02 Jul 2024 20:10:50 +0000
Message-ID: <304624.rc1663106279@nixpkgs.nixlore.dev>
In-Reply-To: <304624.patch.61820de2d4d9@nixpkgs.nixlore.dev>
References: <304624@nixpkgs.nixlore.dev> <304624.patch.61820de2d4d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304624#discussion_r1663106279
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ddns-updater.nix b/nixos/modules/services/networking/ddns-updater.nix
> @@ -0,0 +1,69 @@
> [...]
> +      serviceConfig = {
> +        TimeoutSec = "5min";
> +        Environment =
> +          let
> +            envVars = lib.attrsets.mapAttrsToList (name: value: name + "=" + value) cfg.environmentalVariables;
> +          in
> +          envVars;
> +        ExecStart = "${cfg.package}/bin/ddns-updater";

```suggestion
        ExecStart = lib.getExe cfg.package;
```
