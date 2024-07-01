From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.19
Date: Mon, 01 Jul 2024 20:47:16 +0000
Message-ID: <316975.rc1661525091@nixpkgs.nixlore.dev>
In-Reply-To: <316975.patch.6e9e75f7f221@nixpkgs.nixlore.dev>
References: <316975@nixpkgs.nixlore.dev> <316975.patch.6e9e75f7f221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316975#discussion_r1661525091
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/wivrn.nix b/nixos/modules/services/video/wivrn.nix
> @@ -0,0 +1,170 @@
> [...]
> +
> +      defaultRuntime = mkEnableOption ''
> +        WiVRn Monado as the default OpenXR runtime on the system.
> +        The config can be found at `/etc/xdg/openxr/1/active_runtime.json`.
> +
> +        Note that applications can bypass this option by setting an active
> +        runtime in a writable XDG_CONFIG_DIRS location like `~/.config`
> +      '' // { default = true; };

Shouldn't this *not* be true by default?

https://github.com/NixOS/nixpkgs/blob/nixos-24.05/nixos/modules/services/hardware/monado.nix#L18-L28
