From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/matter-server: init
Date: Sun, 29 Oct 2023 10:24:42 +0000
Message-ID: <264087.rc1375409413@nixpkgs.nixlore.dev>
In-Reply-To: <264087.patch.c0846f900a71@nixpkgs.nixlore.dev>
References: <264087@nixpkgs.nixlore.dev> <264087.patch.c0846f900a71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264087#discussion_r1375409413
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/matter-server.nix b/nixos/modules/services/home-automation/matter-server.nix
> @@ -0,0 +1,123 @@
> [...]
> +        ProtectControlGroups= true;
> +        ProtectHome = true;
> +        ProtectHostname = true;
> +        ProtectKernelLogs = true;
> +        ProtectKernelModules = true;
> +        ProtectKernelTunables = true;
> +        ProtectProc = "invisible";
> +        RestrictAddressFamilies = [ "AF_INET" "AF_INET6" "AF_UNIX" "AF_NETLINK" "AF_BLUETOOTH" ];

```suggestion
        RestrictAddressFamilies = [
        	"AF_INET"
        	"AF_INET6"
        	"AF_UNIX"
        	"AF_NETLINK"
        	"AF_BLUETOOTH"
        ];
```

Expanding lists makes them better readable and more robust when a merge is required.

I'm somewhat surprised by `AF_UNIX`, `AF_NETLINK` and `AF_BLUETOOTH`, since my idea of the matter-server was, that it supported either Thread or WLAN.
