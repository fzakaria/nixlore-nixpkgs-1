From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] {nixos/gpu-screen-recorder,gpu-screen-recorder{-,gtk}}: update to 4.1.11, remove `cap_sys_nice`
Date: Wed, 11 Sep 2024 10:00:03 +0000
Message-ID: <339874.rc1753883247@nixpkgs.nixlore.dev>
In-Reply-To: <339874.patch.7b69d089ca4c@nixpkgs.nixlore.dev>
References: <339874@nixpkgs.nixlore.dev> <339874.patch.7b69d089ca4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339874#discussion_r1753883247
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gpu-screen-recorder.nix b/nixos/modules/programs/gpu-screen-recorder.nix
> @@ -34,6 +50,58 @@ in {
> [...]
> +    # https://github.com/NixOS/nixpkgs/blob/d08e3f934357effb61a9091e945887d2a591cfc7/nixos/modules/hardware/video/nvidia.nix#L612
> +    powerManagement.enable = lib.mkIf cfg.nvidia_suspend_fix;
> +
> +    systemd.services.gpu-screen-recorder = {
> +      description = "GPU Screen Recorder Service";
> +      after = [ "network.target" ];
> +      serviceConfig = {
> +        EnvironmentFile = "-%h/.config/gpu-screen-recorder.env";

How does %h work with none user services?
