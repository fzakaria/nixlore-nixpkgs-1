From: "l4b4r4b4b4" <l4b4r4b4b4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: failed to prepare subPath
Date: Tue, 17 Jun 2025 10:32:36 +0000
Message-ID: <408044.c2979835852@nixpkgs.nixlore.dev>
In-Reply-To: <408044@nixpkgs.nixlore.dev>
References: <408044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408044#issuecomment-2979835852
X-GitHub-Login: l4b4r4b4b4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@numinit 🙏 thx a lot for osting the pr tracker! Been hoping for this tool but havent come across to this point! 
interestingly, I have tried applying this patch in various ways but none resolved the volume mount issue on my rke2 setup. However the following does:
```nix
overlays =
  [
    # Manual patch overlay to fix util-linux 2.41
    (final: prev: {
      util-linux = prev.util-linux.overrideAttrs (oldAttrs: {
        patches =
          oldAttrs.patches or []
          ++ final.lib.singleton (final.fetchpatch {
            url = "https://github.com/util-linux/util-linux/pull/3479.patch";
            hash = "sha256-bJqpZiPli5Pm/XpDA445Ab5jesXrlcnaO6e4V0B3rSw=";
          });
      });
    })
  ]
```

What am I missing?
