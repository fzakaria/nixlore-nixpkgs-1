From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pds: init at 0.4.74, nixos/pds: init
Date: Mon, 23 Dec 2024 02:05:42 +0000
Message-ID: <350645.rc1895157748@nixpkgs.nixlore.dev>
In-Reply-To: <350645.patch.6091da47e56b@nixpkgs.nixlore.dev>
References: <350645@nixpkgs.nixlore.dev> <350645.patch.6091da47e56b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350645#discussion_r1895157748
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pds.nix b/nixos/modules/services/web-apps/pds.nix
> @@ -0,0 +1,232 @@
> [...]
> +        PrivateDevices = true;
> +        ProtectClock = true;
> +        ProtectKernelLogs = true;
> +        ProtectControlGroups = true;
> +        ProtectKernelModules = true;
> +        PrivateMounts = true;
> +        SystemCallArchitectures = [ "native" ];
> +        MemoryDenyWriteExecute = false; # V8 JIT

```suggestion
        MemoryDenyWriteExecute = false; # required by V8 JIT
```
