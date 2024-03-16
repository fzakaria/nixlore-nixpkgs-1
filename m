From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.12
Date: Sat, 16 Mar 2024 12:51:03 +0000
Message-ID: <293058.rc1527168921@nixpkgs.nixlore.dev>
In-Reply-To: <293058.patch.14bc85cffc12@nixpkgs.nixlore.dev>
References: <293058@nixpkgs.nixlore.dev> <293058.patch.14bc85cffc12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293058#discussion_r1527168921
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/wivrn.nix b/nixos/modules/services/video/wivrn.nix
> @@ -0,0 +1,99 @@
> [...]
> +      defaultRuntime = mkEnableOption ''
> +        WiVRn Monado as the default OpenXR runtime on the system. The config can be found at `/etc/xdg/openxr/1/active_runtime.json`.
> +
> +        Note that applications can bypass this option by setting an active
> +        runtime in a writable XDG_CONFIG_DIRS location like `~/.config.`
> +      '';
> +
> +      highPriority = mkEnableOption "high priority capability for wivrn-server";

Mostly everyone will want this, unless they're debugging:
```suggestion
      highPriority = mkEnableOption "high priority capability for wivrn-server" // { default = true; }; 
```
