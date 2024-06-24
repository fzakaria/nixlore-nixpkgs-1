From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.19
Date: Mon, 24 Jun 2024 16:26:43 +0000
Message-ID: <316975.rc1651313935@nixpkgs.nixlore.dev>
In-Reply-To: <316975.patch.6e9e75f7f221@nixpkgs.nixlore.dev>
References: <316975@nixpkgs.nixlore.dev> <316975.patch.6e9e75f7f221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316975#discussion_r1651313935
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/wivrn.nix b/nixos/modules/services/video/wivrn.nix
> @@ -0,0 +1,137 @@
> [...]
> +      wivrn.monadoEnvironment = {
> +        # Default options
> +        # https://gitlab.freedesktop.org/monado/monado/-/blob/4548e1738591d0904f8db4df8ede652ece889a76/src/xrt/targets/service/monado.in.service#L12
> +        XRT_COMPOSITOR_LOG = mkDefault "debug";
> +        XRT_PRINT_OPTIONS = mkDefault "on";
> +        IPC_EXIT_ON_DISCONNECT = mkDefault "off";
> +      };
> +      udev.packages = with pkgs; [ xr-hardware ]; # WiVRn can be used with some wired headsets

```suggestion
      udev.packages = with pkgs; [ xr-hardware android-udev-rules ]; # WiVRn can be used with some wired headsets
```

Nit: it *probably* makes sense to install `android-udev-rules`. If you disagree, just mark this as resolved.
