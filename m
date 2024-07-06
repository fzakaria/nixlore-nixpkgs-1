From: "shadyalfred" <shadyalfred@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bumblebee: should not depend on broken nvidia_11_legacy390
Date: Sat, 06 Jul 2024 16:27:15 +0000
Message-ID: <319838.c2211812450@nixpkgs.nixlore.dev>
In-Reply-To: <319838@nixpkgs.nixlore.dev>
References: <319838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319838#issuecomment-2211812450
X-GitHub-Login: shadyalfred
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still think your problems are caused by incorrect use of `overrideAttrs`.

I followed your corrections, nice catch with `primusLib` btw, I don’t know why it didn’t show any error when it was evaluated.

> `nix-store --query --referrers`

A very helpful command, thanks!

I think I’ve found the issue.

https://github.com/NixOS/nixpkgs/blob/c0d0be00d4ecc4b51d2d6948e37466194c1e6c51/nixos/modules/hardware/video/bumblebee.nix#L80

`nvidia_x11` was hard coded here when setting the `bumblebee` option to `true`. Fixed by adding this
```nix
  boot.kernelPackages = pkgs.linuxKernel.packages.linux_6_1.extend (final: prev: {
    nvidia_x11 = prev.nvidia_x11_legacy390;
  });
```

Now nvidia 550 does not get installed.
