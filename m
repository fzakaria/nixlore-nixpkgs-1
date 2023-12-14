From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11.dc_535: 535.129.03
Date: Thu, 14 Dec 2023 18:04:50 +0000
Message-ID: <273876.rc1427082497@nixpkgs.nixlore.dev>
In-Reply-To: <273876.patch.6e4d90f0b035@nixpkgs.nixlore.dev>
References: <273876@nixpkgs.nixlore.dev> <273876.patch.6e4d90f0b035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273876#discussion_r1427082497
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -584,24 +586,50 @@ in {
> [...]
> +                unitConfig.Requires = [ "network-online.target" ];
> +                serviceConfig = {
> +                  Type = "forking";
> +                  TimeoutStartSec = 240;
> +                  ExecStart = let
> +                    nv-fab-conf = settingsFormat.generate "fabricmanager.conf" cfg.datacenter.settings;
> +                    in
> +                      nvidia_x11.fabricmanager + "/bin/nv-fabricmanager -c " + nv-fab-conf;

```suggestion
                      "${lib.getExe nvidia_x11.fabricmanager} -c ${nv-fab-conf}";
```
