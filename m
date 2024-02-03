From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Sat, 03 Feb 2024 22:42:19 +0000
Message-ID: <284507.rc1477135741@nixpkgs.nixlore.dev>
In-Reply-To: <284507@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1477135741
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit.nix b/nixos/modules/services/hardware/nvidia-container-toolkit.nix
> @@ -0,0 +1,84 @@
> [...]
> +      description = "Container Device Interface (CDI) for Nvidia generator";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "systemd-udev-settle.service" ];
> +      serviceConfig = {
> +        ExecStart = let
> +          script = pkgs.writeScriptBin "nvidia-cdi-generator" ''
> +            #! ${pkgs.runtimeShell}
> +            mkdir -p /var/run/cdi

Is `/var/run` hard-coded somewhere upstream? We generally do not want to manage this kind of directories using scripts. Instead we rely on (`man 5 systemd.exec`) `{Runtime,State,...}Directory` (corresponding to `/run`, `/var/lib`, etc and different persistence semantics). In the longer term it'll probably also be easier to migrate to a systemd-agnostic/abstract service layer if we actually had modeled all of these directories declaratively
