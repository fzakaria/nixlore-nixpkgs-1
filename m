From: "yves-tutti" <yves-tutti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio system not working after an system upgrade on my thinkpad x1yoga gen5
Date: Tue, 30 Jul 2024 22:23:47 +0000
Message-ID: <330685.c2259307241@nixpkgs.nixlore.dev>
In-Reply-To: <330685@nixpkgs.nixlore.dev>
References: <330685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330685#issuecomment-2259307241
X-GitHub-Login: yves-tutti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on the findings by @Yarny0 I found two patches which are in 6.10.y kernel-branch but not in the 6.6.43 release. By applying them to 6.6.43 in the current nixos-24.05 it seems work again.

boot.kernelPatches
```nix
      boot.kernelPatches = [
        { name = "fix-1";
          patch =  builtins.fetchurl {
            url = "https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/patch/sound/soc/soc-topology.c?id=e0e7bc2cbee93778c4ad7d9a792d425ffb5af6f7";
            sha256 = "sha256:1y5nv1vgk73aa9hkjjd94wyd4akf07jv2znhw8jw29rj25dbab0q";
          };
        }
        { name = "fix-2";
          patch = builtins.fetchurl {
            url = "https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/patch/sound/soc/soc-topology.c?id=0298f51652be47b79780833e0b63194e1231fa34";
            sha256 = "sha256:14xb6nmsyxap899mg9ck65zlbkvhyi8xkq7h8bfrv4052vi414yb";
          };
        }
      ];
```
