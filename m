From: "iamtimmy" <iamtimmy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oversteer: fix udev rule package paths
Date: Fri, 13 Dec 2024 19:50:39 +0000
Message-ID: <364728.rc1884451387@nixpkgs.nixlore.dev>
In-Reply-To: <364728.rc1884374130@nixpkgs.nixlore.dev>
References: <364728@nixpkgs.nixlore.dev> <364728.rc1884374130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364728#discussion_r1884451387
X-GitHub-Login: iamtimmy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/oversteer/package.nix b/pkgs/by-name/ov/oversteer/package.nix
> @@ -87,6 +89,8 @@ stdenv.mkDerivation {
>    postInstall = ''
>      substituteInPlace $out/lib/udev/rules.d/* \
>        --replace /bin/sh ${bash}/bin/sh
> +    substituteInPlace $out/lib/udev/rules.d/* \
> +      --replace /usr/bin/evdev-joystick ${linuxConsoleTools}/bin/evdev-joystick

Thank you for taking a look at my pr so fast. I've updated the commit message and commit.

The suggested change did not work because the function fails on the other two evdev rules. I've instead used --replace-warn. The package passes and these two messages are printed to stdout during rebuild:
```
oversteer> substituteStream() in derivation oversteer-0.8.3: WARNING: pattern /usr/bin/evdev-joystick doesn't match anything in file '/nix/store/x3rlbl61p4km8nryyzh8286a0hzfv47y-oversteer-0.8.3/lib/udev/rules.d/99-logitech-wheel-perms.rules'
oversteer> substituteStream() in derivation oversteer-0.8.3: WARNING: pattern /usr/bin/evdev-joystick doesn't match anything in file '/nix/store/x3rlbl61p4km8nryyzh8286a0hzfv47y-oversteer-0.8.3/lib/udev/rules.d/99-thrustmaster-wheel-perms.rules'
```
