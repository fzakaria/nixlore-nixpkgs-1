From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oversteer: fix udev rule package paths
Date: Fri, 13 Dec 2024 19:11:38 +0000
Message-ID: <364728.rc1884374130@nixpkgs.nixlore.dev>
In-Reply-To: <364728.patch.41135a0fd842@nixpkgs.nixlore.dev>
References: <364728@nixpkgs.nixlore.dev> <364728.patch.41135a0fd842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364728#discussion_r1884374130
X-GitHub-Login: philiptaron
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

```suggestion
      --replace-fail /usr/bin/evdev-joystick ${linuxConsoleTools}/bin/evdev-joystick
```

- https://github.com/NixOS/nixpkgs/issues/356002
