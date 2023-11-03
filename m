From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i915 doesn't work in Linux 6.6.0
Date: Fri, 03 Nov 2023 17:34:05 +0000
Message-ID: <265187.c1792861395@nixpkgs.nixlore.dev>
In-Reply-To: <265187@nixpkgs.nixlore.dev>
References: <265187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265187#issuecomment-1792861395
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or if you want to spend the CPU cycles, apply the contents of the PR yourself, until the PR lands.

```nix
boot.kernelPatches = let
      inherit (lib.kernel) yes;
    in [
      {
        name = "264832";
        patch = null;
        extraStructuredConfig = {
          FRAMEBUFFER_CONSOLE_DETECT_PRIMARY = yes;
          DRM_FBDEV_EMULATION = yes;
        };
      }
    ];
```

Naturally this will result in rebuilding the kernel.
