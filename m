From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.uptime-kuma.settings.DATA_DIR is not defined as default value
Date: Wed, 03 Jul 2024 08:53:46 +0000
Message-ID: <324105.c2205460143@nixpkgs.nixlore.dev>
In-Reply-To: <324105@nixpkgs.nixlore.dev>
References: <324105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324105#issuecomment-2205460143
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our Uptime Kuma's systemd service is hardened.
https://github.com/NixOS/nixpkgs/blob/febd932858cfbc93d920a2ed6b9d852e93d3ad00/nixos/modules/services/monitoring/uptime-kuma.nix#L51-L72
`ProtectSystem=strict` means the entire file system hierarchy is mounted read-only,
`StateDirectory=uptime-kuma` is used to make `/var/lib/uptime-kuma` writable.

For more info, see `man 5 systemd.exec`.
Also, `ReadWritePaths` and `SupplementaryGroups` (I think it still works with `DynamicUser=true`) might be useful.
