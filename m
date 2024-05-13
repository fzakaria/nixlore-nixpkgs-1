From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Mon, 13 May 2024 17:59:34 +0000
Message-ID: <279789.rc1598849783@nixpkgs.nixlore.dev>
In-Reply-To: <279789.rc1597750171@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev> <279789.rc1597750171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#discussion_r1598849783
X-GitHub-Login: nazarewk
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

it is needed, I think code paths in kernel/drivers do not decompress EDID files or at least not properly. Don't remember the details, but i tried to investigate quite extensively (without much knowledge of C/C++ itself)
