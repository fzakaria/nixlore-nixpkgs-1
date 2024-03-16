From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.12
Date: Sat, 16 Mar 2024 12:59:35 +0000
Message-ID: <293058.rc1527169885@nixpkgs.nixlore.dev>
In-Reply-To: <293058.patch.14bc85cffc12@nixpkgs.nixlore.dev>
References: <293058@nixpkgs.nixlore.dev> <293058.patch.14bc85cffc12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293058#discussion_r1527169885
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/wivrn.nix b/nixos/modules/services/video/wivrn.nix
> @@ -0,0 +1,99 @@
> [...]
> +      openFirewall = mkEnableOption "the default ports in the firewall for the WiVRn server";
> +
> +      defaultRuntime = mkEnableOption ''
> +        WiVRn Monado as the default OpenXR runtime on the system. The config can be found at `/etc/xdg/openxr/1/active_runtime.json`.
> +
> +        Note that applications can bypass this option by setting an active
> +        runtime in a writable XDG_CONFIG_DIRS location like `~/.config.`
> +      '';

And actually, WiVRn does too: https://github.com/Meumeu/WiVRn/blob/e755c29ba97712f609820a706e04f26e59b0b3bd/server/active_runtime.cpp#L25-L48
But only after a client connects, so this option should stay and also be enabled by default.

```suggestion
        Note that applications can bypass this option by setting an active
        runtime in a writable XDG_CONFIG_DIRS location like `~/.config.`
      '' // { default = true; };
```
