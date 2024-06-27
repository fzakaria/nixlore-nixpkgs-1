From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: move TOPOLOGY_FILE_PATH and DATABASE_PATH into nvidia-fabricmanager service definition
Date: Thu, 27 Jun 2024 15:55:32 +0000
Message-ID: <320830.rc1657394637@nixpkgs.nixlore.dev>
In-Reply-To: <320830.patch.70ff2154497c@nixpkgs.nixlore.dev>
References: <320830@nixpkgs.nixlore.dev> <320830.patch.70ff2154497c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320830#discussion_r1657394637
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -628,7 +624,14 @@ in
> [...]
>                      ExecStart =
>                        let
> -                        nv-fab-conf = settingsFormat.generate "fabricmanager.conf" cfg.datacenter.settings;
> +                        # Since these rely on the `nvidia_x11.fabricmanager` derivation, they're
> +                        # unsuitable to be mentioned in the configuration defaults, but they _can_
> +                        # be overridden in `cfg.datacenter.settings` if needed.
> +                        fabricManagerConfDefaults = {
> +                          TOPOLOGY_FILE_PATH = "${nvidia_x11.fabricmanager}/share/nvidia-fabricmanager/nvidia/nvswitch";

Sanity-check: here `nvidia_x11 != null` because it's guarded by `cfg.enable`?
