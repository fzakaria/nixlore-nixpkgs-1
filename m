From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] hylafaxplus: 7.0.9 -> 7.0.10, misc improvements (also module)
Date: Mon, 03 Feb 2025 20:17:12 +0000
Message-ID: <376418.rc1939970530@nixpkgs.nixlore.dev>
In-Reply-To: <376418.rc1938562953@nixpkgs.nixlore.dev>
References: <376418@nixpkgs.nixlore.dev> <376418.rc1938562953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376418#discussion_r1939970530
X-GitHub-Login: Yarny0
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

Done.
