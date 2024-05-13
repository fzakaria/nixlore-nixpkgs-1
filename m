From: "FlyingWombat" <FlyingWombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Mon, 13 May 2024 00:23:03 +0000
Message-ID: <279789.rc1597750171@nixpkgs.nixlore.dev>
In-Reply-To: <279789.patch.676a51c41fc8@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev> <279789.patch.676a51c41fc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#discussion_r1597750171
X-GitHub-Login: FlyingWombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/display.nix b/nixos/modules/services/hardware/display.nix
> @@ -0,0 +1,235 @@
> [...]
> +        if list == [ ] then null else
> +        (pkgs.buildEnv {
> +          name = "firmware-edid";
> +          paths = list;
> +          pathsToLink = [ "/lib/firmware/edid" ];
> +          ignoreCollisions = true;
> +        }) // {
> +          compressFirmware = false;

We shouldn't actually need `compressFirmware = false;`, since the kernel is built with compressed firmware support by default. While this looks trivial either way (compression vs nixos config complexity), I still think it should be removed if it isn't needed. If it is needed, then I think that means there are other problems with how nixos is configuring the kernel.
