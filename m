From: "l4b4r4b4b4" <l4b4r4b4b4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: failed to prepare subPath
Date: Sun, 08 Jun 2025 06:45:41 +0000
Message-ID: <408044.c2953632678@nixpkgs.nixlore.dev>
In-Reply-To: <408044@nixpkgs.nixlore.dev>
References: <408044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408044#issuecomment-2953632678
X-GitHub-Login: l4b4r4b4b4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Im using rke2 on unstable and keep running into the same issue. Will try the referenced workarounds and post more Info.

It took 12h on 4 cores to compile everything from scratch but the following did the trick for me resolving the issue on rke2
```nix
nixpkgs.config.packageOverrides = pkgs: {
    # Fix for util-linux 2.41 subPath issues in Kubernetes/RKE2
    # Same fix as applied to K3s in NixOS (TODO #405952: remove when staging merges)
  util-linux = pkgs.util-linux.overrideAttrs (prev: {
    patches =
      prev.patches or []
      ++ pkgs.lib.singleton (pkgs.fetchpatch {
        url = "https://github.com/util-linux/util-linux/pull/3479.patch";
        hash = "sha256-bJqpZiPli5Pm/XpDA445Ab5jesXrlcnaO6e4V0B3rSw=";
      });
  });
};
```
