From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] hylafaxplus: 7.0.9 -> 7.0.10, misc improvements (also module)
Date: Sun, 02 Feb 2025 19:42:17 +0000
Message-ID: <376418.rc1938562953@nixpkgs.nixlore.dev>
In-Reply-To: <376418.patch.455c195fe452@nixpkgs.nixlore.dev>
References: <376418@nixpkgs.nixlore.dev> <376418.patch.455c195fe452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376418#discussion_r1938562953
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hylafax/modem-default.nix b/nixos/modules/services/networking/hylafax/modem-default.nix
> @@ -16,7 +16,7 @@
>    SessionTracing = "0x78701";
>    UUCPLockDir = "/var/lock";
>  
> -  SendPageCmd = "${pkgs.coreutils}/bin/false"; # prevent pager transmit
> -  SendUUCPCmd = "${pkgs.coreutils}/bin/false"; # prevent UUCP transmit
> +  SendPageCmd = pkgs.lib.meta.getExe' pkgs.coreutils "false"; # prevent pager transmit
> +  SendUUCPCmd = pkgs.lib.meta.getExe' pkgs.coreutils "false"; # prevent UUCP transmit

```suggestion
  SendPageCmd = lib.getExe' pkgs.coreutils "false"; # prevent pager transmit
  SendUUCPCmd = lib.getExe' pkgs.coreutils "false"; # prevent UUCP transmit
```
We should use lib directly from inputs
