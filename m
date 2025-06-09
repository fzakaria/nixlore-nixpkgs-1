From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postgresql: move postStart into separate unit
Date: Mon, 09 Jun 2025 16:02:02 +0000
Message-ID: <403645.rc2135999876@nixpkgs.nixlore.dev>
In-Reply-To: <403645.rc2090626333@nixpkgs.nixlore.dev>
References: <403645@nixpkgs.nixlore.dev> <403645.rc2090626333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403645#discussion_r2135999876
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -872,11 +840,74 @@ in
> [...]
> +              SELECT pg_is_in_recovery() \gset
> +              \if :pg_is_in_recovery
> +              \i still-recovering
> +              \endif
> +            EOF
> +          }
> +          while ! check-connection 2> /dev/null; do
> +              if ! systemctl is-active --quiet postgresql.service; then exit 1; fi

Fwiw I still get `active` on my postgresql host when running

```
systemd-run  --collect --wait --pty -p User=nobody -p RestrictNamespaces=yes -p Restri
ctSUIDSGID=yes -p RestrictAddressFamilies=AF_UNIX -p ProtectSystem=strict -p ProtectHome=yes -p MemoryDenyWriteExecute=yes -p PrivateDevices=yes -p PrivateMounts=yes -p SystemCallArchitectures=native -p RestrictRealtime=yes -p DevicePolicy=closed -p CapabilityBoundingSet= -p ProcSubset=pid -p ProtectClock=yes -p ProtectControlGroups=yes -p ProtectHostname=yes -p ProtectKernelLogs=yes -p ProtectKernelModules=yes -p ProtectKernelTunables=yes -p ProtectProc=invisible -p SystemCallFilter=@system-service -p SystemCallFilter=~@privileged -p SystemCallFilter=~@resources -p RemoveIPC=yes -p PrivateTmp=yes -p NoNewPrivileges=yes -p LockPersonality=yes -p UMask=0027 -- systemctl is-active postgresql
```

which essentially cotnains all hardening options from postgresql.service.

Also, when uncommenting the `while ! check-connection` part (i.e. to always execute `systemctl is-active`) I still don't get this message.

What am I missing to reproduce this?
