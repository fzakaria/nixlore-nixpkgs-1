From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Tue, 06 Feb 2024 01:42:27 +0000
Message-ID: <284507.rc1479126319@nixpkgs.nixlore.dev>
In-Reply-To: <284507@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1479126319
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +      after = [ "systemd-udev-settle.service" ];
> +      serviceConfig = {
> +        RuntimeDirectory = "cdi";
> +        RemainAfterExit = true;
> +        ExecStart = let
> +          script = (pkgs.writeScriptBin "nvidia-cdi-generator"
> +            (import ./cdi-generate.nix { inherit config pkgs; })); in
> +          "${script}/bin/nvidia-cdi-generator";

Could be `lib.getExe script`
