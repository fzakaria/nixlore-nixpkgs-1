From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/routinator: init module
Date: Thu, 13 Feb 2025 12:27:37 +0000
Message-ID: <380046.rc1954407868@nixpkgs.nixlore.dev>
In-Reply-To: <380046.patch.c468f4e2614d@nixpkgs.nixlore.dev>
References: <380046@nixpkgs.nixlore.dev> <380046.patch.c468f4e2614d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380046#discussion_r1954407868
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/routinator.nix b/nixos/modules/services/networking/routinator.nix
> @@ -0,0 +1,188 @@
> [...]
> +        ProtectClock = true;
> +        ProtectControlGroups = true;
> +        ProtectHome = true;
> +        ProtectHostname = true;
> +        ProtectKernelModules = true;
> +        ProtectKernelTunables = true;
> +        ProtectSystem = "strict";
> +        RestrictAddressFamilies = "AF_UNIX AF_INET AF_INET6";

```suggestion
        RestrictAddressFamilies = [
        	"AF_INET"
        	"AF_INET6"
        	"AF_UNIX"
        ];
```

What you have works, but I think structuring it as a list makes it cleaner.
