From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.19
Date: Thu, 04 Jul 2024 13:17:47 +0000
Message-ID: <316975.rc1665702540@nixpkgs.nixlore.dev>
In-Reply-To: <316975.patch.6e9e75f7f221@nixpkgs.nixlore.dev>
References: <316975@nixpkgs.nixlore.dev> <316975.patch.6e9e75f7f221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316975#discussion_r1665702540
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/wivrn.nix b/nixos/modules/services/video/wivrn.nix
> @@ -0,0 +1,170 @@
> [...]
> +      # We need cap_sys_nice for asynchronous reprojection
> +      capabilities = "cap_sys_nice+eip";
> +      source = getExe cfg.package;
> +    };
> +
> +    systemd.user = {
> +      services.wivrn = {
> +        description = "WiVRn XR runtime service module";

```suggestion
        description = "WiVRn XR runtime service module";
        environment = {
          # Default options
          # https://gitlab.freedesktop.org/monado/monado/-/blob/598080453545c6bf313829e5780ffb7dde9b79dc/src/xrt/targets/service/monado.in.service#L12
          XRT_COMPOSITOR_LOG = mkDefault "debug";
          XRT_PRINT_OPTIONS = mkDefault "on";
          IPC_EXIT_ON_DISCONNECT = mkDefault "off";
        };
```
