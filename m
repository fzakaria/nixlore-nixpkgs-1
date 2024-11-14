From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.19
Date: Thu, 14 Nov 2024 19:46:33 +0000
Message-ID: <316975.c2477276444@nixpkgs.nixlore.dev>
In-Reply-To: <316975@nixpkgs.nixlore.dev>
References: <316975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316975#issuecomment-2477276444
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what in the world is going on here, it looks like literally nothing can connect via unix domain sockets somehow? is this in a sandbox?

The systemd service is hardened, that might be related

```nix
            # Hardening options
            CapabilityBoundingSet = [ "CAP_SYS_NICE" ];
            AmbientCapabilities = [ "CAP_SYS_NICE" ];
            LockPersonality = true;
            NoNewPrivileges = true;
            PrivateTmp = true;
            ProtectClock = true;
            ProtectControlGroups = true;
            ProtectKernelLogs = true;
            ProtectKernelModules = true;
            ProtectKernelTunables = true;
            ProtectProc = "invisible";
            ProtectSystem = "strict";
            RemoveIPC = true;
            RestrictNamespaces = true;
            RestrictSUIDSGID = true;
```
