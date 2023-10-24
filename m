From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/bitcraze: init, cfclient: init at 2023.6
Date: Tue, 24 Oct 2023 13:23:40 +0000
Message-ID: <263132.rc1370149641@nixpkgs.nixlore.dev>
In-Reply-To: <263132.patch.81f38bc2c3c8@nixpkgs.nixlore.dev>
References: <263132@nixpkgs.nixlore.dev> <263132.patch.81f38bc2c3c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263132#discussion_r1370149641
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/bitcraze.nix b/nixos/modules/hardware/bitcraze.nix
> @@ -0,0 +1,23 @@
> [...]
> +    enable = lib.mkOption {
> +      type = lib.types.bool;
> +      default = false;
> +      description = lib.mdDoc ''
> +        Enables Bitcraze Crazyflie udev rules and ensures 'plugdev' group exists.
> +        This is a prerequisite to using Bitcraze Crazyflie devices without being root, since Bitcraze Crazyflie USB descriptors will be owned by plugdev through udev.
> +      '';
> +    };

`mkEnableOption` prepends the content with "Whether to enable", which is why the first sentence might look a bit weird.

```suggestion
    enable = lib.mkEnableOption (lib.mdDoc ''
      Bitcraze Crazyflie udev rules and ensure 'plugdev' group exists.
      
      This is a prerequisite to using Bitcraze Crazyflie devices without being root, since Bitcraze Crazyflie USB descriptors will be owned by plugdev through udev.
    '');

```
