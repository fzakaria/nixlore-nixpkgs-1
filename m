From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/rustical: init module
Date: Sun, 19 Oct 2025 15:54:29 +0000
Message-ID: <424188.rc2443374391@nixpkgs.nixlore.dev>
In-Reply-To: <424188.patch.9c45cbc4e1be@nixpkgs.nixlore.dev>
References: <424188@nixpkgs.nixlore.dev> <424188.patch.9c45cbc4e1be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424188#discussion_r2443374391
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/rustical.nix b/nixos/modules/services/networking/rustical.nix
> @@ -0,0 +1,170 @@
> [...]
> +          CapabilityBoundingSet = "";
> +          AmbientCapabilities = "";
> +          PrivateDevices = "yes";
> +          PrivateTmp = "yes";
> +          NoNewPrivileges = "yes";
> +          ReadWritePaths = cfg.dataDir;
> +          ProtectHostname = "yes";
> +          ProtectClock = "yes";

There's more hardening that can be done here

```suggestion
          # Hardening
          SystemCallFilter = [
            "@system-service"
            "~@privileged @resources"
          ];
          SystemCallErrorNumber = "EPERM";
          ProtectSystem = "strict";
          ProtectHome = "yes";
          ProtectKernelTunables = "yes";
          ProtectKernelModules = "yes";
          ProtectControlGroups = "yes";
          ProtectProc = "invisible";
          ProcSubset = "pid";
          CapabilityBoundingSet = "";
          AmbientCapabilities = "";
          PrivateDevices = "yes";
          PrivateTmp = "yes";
          NoNewPrivileges = "yes";
          ReadWritePaths = cfg.dataDir;
          ProtectHostname = "yes";
          ProtectClock = "yes";
          RestrictRealtime = "yes";
          RestrictNamespaces = "";
          LockPersonality = "yes";
          MemoryDenyWriteExecute = "yes";
          ProtectKernelLogs = "yes";
          RemoveIPC = "yes";
          DeviceAllow = "";
          UMask = "0027";
          RestrictAddressFamilies = [
            "AF_INET"
            "AF_INET6"
          ];
```
