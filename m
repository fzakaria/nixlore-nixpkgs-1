From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/zcfan: init
Date: Sun, 19 Oct 2025 14:45:56 +0000
Message-ID: <433230.rc2443346337@nixpkgs.nixlore.dev>
In-Reply-To: <433230.patch.d83299017ee1@nixpkgs.nixlore.dev>
References: <433230@nixpkgs.nixlore.dev> <433230.patch.d83299017ee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433230#discussion_r2443346337
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251019144556.UU2ZyelsSTDjXQbE7bX-8nFjTcNgkJcj9bFu7hPgcSY@z>

> diff --git a/nixos/modules/services/hardware/zcfan.nix b/nixos/modules/services/hardware/zcfan.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +    environment.etc."zcfan.conf".text = cfg.settings;
> +
> +    systemd.services = {
> +      zcfan = {
> +        serviceConfig = {
> +          Restart = "on-failure";
> +          RestartSec = "30s";

Could you check whether the service still works with granular access?

```suggestion
          RestartSec = "30s";
          
          PrivateDevices = true;
          ProtectKernelTunables = true;
          ReadWritePaths = [
            "/proc/acpi/ibm/fan"
            "/sys/class/hwmon"
          ];
```

Ref https://github.com/cdown/zcfan/blob/42b149b8c6bf1823b19e7c026d82c0f1c9863e52/zcfan.c#L13-L14
