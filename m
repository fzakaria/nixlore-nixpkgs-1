From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.12
Date: Sat, 16 Mar 2024 13:33:18 +0000
Message-ID: <293058.rc1527174196@nixpkgs.nixlore.dev>
In-Reply-To: <293058.rc1527169034@nixpkgs.nixlore.dev>
References: <293058@nixpkgs.nixlore.dev> <293058.rc1527169034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293058#discussion_r1527174196
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/wivrn.nix b/nixos/modules/services/video/wivrn.nix
> @@ -0,0 +1,99 @@
> [...]
> +      enable = mkEnableOption "WiVRn, an OpenXR streaming application";
> +
> +      package = mkPackageOption pkgs "wivrn" { };
> +
> +      openFirewall = mkEnableOption "the default ports in the firewall for the WiVRn server";
> +
> +      defaultRuntime = mkEnableOption ''
> +        WiVRn Monado as the default OpenXR runtime on the system. The config can be found at `/etc/xdg/openxr/1/active_runtime.json`.

See [the definition of `mkEnableOption`](https://github.com/NixOS/nixpkgs/blob/master/lib/options.nix#L103). This change would be grammatically incorrect and have the wrong case.

If there's anything to nit here, it'd be removing the period at the end of this description (changing `~/.config.` to `~/.config`).
