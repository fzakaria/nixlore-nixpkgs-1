From: "sbrow" <sbrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/Technitium_DNS_Server:_=E2=80=9Caccess_denied?= =?utf-8?q?=E2=80=9D_at_/var/lib/technitium-dns-server?=
Date: Sun, 11 Oct 2026 19:34:22 +0000
Message-ID: <416320.c6112887051@nixpkgs.nixlore.dev>
In-Reply-To: <416320@nixpkgs.nixlore.dev>
References: <416320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416320#issuecomment-6112887051
X-GitHub-Login: sbrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Results of cat below. I am also behind on nixpkgs, so I'm running a `nix flake update` and we'll see if maybe that fixes it.

```service
# /etc/systemd/system/technitium-dns-server.service -> /nix/store/yj8i4xynk4h3iqpyd3f6mxj63fq420dd-unit-technitium-dns-server.service/technitium-dns-server.service
[Unit]
After=network.target
Description=Technitium DNS Server

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/dkij3qk5h8rwzysr42w02knfl95vz8q8-glibc-locales-2.42-67/lib/locale/locale-archive"
Environment="PATH=/nix/store/sr26flm2nkfa12dkrwj2630kqsfakky4-coreutils-9.11/bin:/nix/store/zjwih3d9rrrw4ixll52wsy0538p7vdfd-findutils-4.10.0/bin:/nix/store/w8xlvapzxcz23ba312q119p57bnc7200-gnugrep-3.12/bin:/nix/store/0hamsiy8hsyfw1hmizbc3bf93ad7fa1v-gnused-4.9/bin:/nix/store/rd05syhv5v5999907a2n1r37sgi19vpd-systemd-260.2/bin:/nix/store/sr26flm2nkfa12dkrwj2630kqsfakky4-coreutils-9.11/sbin:/nix/store/zjwih3d9rrrw4ixll52wsy0538p7vdfd-findutils-4.10.0/sbin:/nix/store/w8xlvapzxcz23ba312q119p57bnc7200-gnugrep-3.12/sbin:/nix/store/0hamsiy8hsyfw1hmizbc3bf93ad7fa1v-gnused-4.9/sbin:/nix/store/rd05syhv5v5999907a2n1r37sgi19vpd-systemd-260.2/sbin"
Environment="TZDIR=/nix/store/ga3b95jkyvknam1nxl25r95nyk87ix25-tzdata-2026b/share/zoneinfo"
AmbientCapabilities=CAP_NET_BIND_SERVICE
BindPaths=
CacheDirectory=technitium
CapabilityBoundingSet=CAP_NET_BIND_SERVICE
DynamicUser=true
ExecStart=/nix/store/z0ar8sclll6r27vn6svgq1x6zrjhxrmx-technitium-dns-server-15.2.0/bin/technitium-dns-server $STATE_DIRECTORY
KillSignal=SIGINT
LockPersonality=true
LogsDirectory=technitium
NoNewPrivileges=true
PrivateDevices=true
PrivateMounts=true
PrivateTmp=true
ProtectClock=true
ProtectControlGroups=true
ProtectHome=true
ProtectHostname=true
ProtectKernelLogs=true
ProtectKernelModules=true
ProtectKernelTunables=true
ProtectSystem=strict
ReadWritePaths=/var/lib/technitium /var/log/technitium /var/cache/technitium
RemoveIPC=true
Restart=always
RestartSec=10
RestrictAddressFamilies=AF_INET AF_INET6 AF_UNIX AF_NETLINK
RestrictNamespaces=true
RestrictRealtime=true
RestrictSUIDSGID=true
StateDirectory=technitium
TimeoutStopSec=10
WorkingDirectory=/var/lib/technitium

[Install]
WantedBy=multi-user.target
