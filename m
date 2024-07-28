From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hid-fanatecff: init module
Date: Sun, 28 Jul 2024 20:31:41 +0000
Message-ID: <300682.rc1694319617@nixpkgs.nixlore.dev>
In-Reply-To: <300682.patch.6f7734435b07@nixpkgs.nixlore.dev>
References: <300682@nixpkgs.nixlore.dev> <300682.patch.6f7734435b07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300682#discussion_r1694319617
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hid-fanatecff/default.nix b/pkgs/os-specific/linux/hid-fanatecff/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +    substituteInPlace fanatec.rules \
> +      --replace-fail "/bin/sh" "${bash}/bin/sh"
> +    substituteInPlace fanatec.rules \
> +      --replace-fail "/usr/bin/evdev-joystick" "${linuxConsoleTools}/bin/evdev-joystick"
> +
> +    runHook postPatch
> +  '';

```suggestion
  postPatch = ''
    substituteInPlace fanatec.rules \
      --replace-fail "/bin/sh" "${bash}/bin/sh"
    substituteInPlace fanatec.rules \
      --replace-fail "/usr/bin/evdev-joystick" "${linuxConsoleTools}/bin/evdev-joystick"
  '';
```
we don't want to break patches
