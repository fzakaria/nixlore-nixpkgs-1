From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: only use uinstall when on armv7
Date: Sat, 25 May 2024 15:05:55 +0000
Message-ID: <314506.rc1614722985@nixpkgs.nixlore.dev>
In-Reply-To: <314506.rc1614545290@nixpkgs.nixlore.dev>
References: <314506@nixpkgs.nixlore.dev> <314506.rc1614545290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314506#discussion_r1614722985
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -301,10 +301,10 @@ let
> [...]
>        '';
>  
> -      # Some image types need special install targets (e.g. uImage is installed with make uinstall)
> +      # Some image types need special install targets (e.g. uImage is installed with make uinstall on arm)
>        installTargets = [
>          (kernelConf.installTarget or (
> -          /**/ if kernelConf.target == "uImage" then "uinstall"
> +          /**/ if kernelConf.target == "uImage" && stdenv.hostPlatform.isArmv7 then "uinstall"

Good point! Follow up is here: https://github.com/NixOS/nixpkgs/pull/314622
