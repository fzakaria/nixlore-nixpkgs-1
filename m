From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailscale: only autoconnect after backend is up
Date: Thu, 12 Sep 2024 08:23:12 +0000
Message-ID: <338210.rc1756380310@nixpkgs.nixlore.dev>
In-Reply-To: <338210.patch.d25d241e3819@nixpkgs.nixlore.dev>
References: <338210@nixpkgs.nixlore.dev> <338210.patch.d25d241e3819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338210#discussion_r1756380310
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -121,10 +121,16 @@ in {
> [...]
>        };
> -      script = ''
> -        status=$(${config.systemd.package}/bin/systemctl show -P StatusText tailscaled.service)
> -        if [[ $status != Connected* ]]; then
> -          ${cfg.package}/bin/tailscale up --auth-key 'file:${cfg.authKeyFile}' ${escapeShellArgs cfg.extraUpFlags}
> +      # https://github.com/tailscale/tailscale/blob/v1.72.1/ipn/backend.go#L24-L32
> +      script = let
> +        statusCommand = "${lib.getExe cfg.package} status --json | ${lib.getExe pkgs.jq} -r '.BackendState'";

```suggestion
        statusCommand = "${lib.getExe cfg.package} status --json --peers=false | ${lib.getExe pkgs.jq} -r '.BackendState'";
```
for me that reduced the outputted json by a lot
