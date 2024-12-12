From: "jmickelin" <jmickelin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] prusa-slicer: 2.8.0 -> 2.8.1
Date: Thu, 12 Dec 2024 13:53:37 +0000
Message-ID: <358215.c2539021407@nixpkgs.nixlore.dev>
In-Reply-To: <358215@nixpkgs.nixlore.dev>
References: <358215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358215#issuecomment-2539021407
X-GitHub-Login: jmickelin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good to me. Better to get it working than to let perfect be the enemy of the good. My nitpick is just a nitpick, and I figure all the patches we add here will be removed once 2.9.0 comes out anyway.

@cbat98: The checks say that this can be merged without waiting for approvals, so should we do that? Otherwise, I believe there is a thread on the NixOS discourse for requesting reviews.

If you want to get `2.9.0-alpha1` working now, you can use this overlay (referencing my fork with the fixes). There was one additional boost dependency that was undeclared, compared to 2.8.1. I've been successfully using it on `nixpkgs-24.11`:

```nix
final: prev: {
  # - Explicit dependency on OCCT 7.6.1, since 7.6.2 and above introduced a bug with chamfers:
  #   https://github.com/prusa3d/PrusaSlicer/commit/c6a02106fd1d3caa9a48a6b7c2bdd04546b24485#diff-54d1bb7ea7d9b83fb3c587bc042046732a50bb843a067cd86c445bafbb6ba1eeR7
  prusa-slicer = (prev.prusa-slicer.override {
    opencascade-occt_7_6 = prev.opencascade-occt_7_6.overrideAttrs {
      version = "7.6.1";
      src = prev.fetchurl {
        name = "occt-V7_6_1.tar.gz";
        url = "https://git.dev.opencascade.org/gitweb/?p=occt.git;a=snapshot;h=V7_6_1;sf=tgz";
        hash = "sha256-PZVrLSbR7nWsArIeg47YtHMdnpFAHK5K80VbVrAA9W0=";
      };
    };
  }).overrideAttrs (old: rec {
    version = "2.9.1-alpha1";
    src = prev.fetchFromGitHub {
      owner = "jmickelin";
      repo = "PrusaSlicer";
      hash = "sha256-LMMsQgtF/qKqbREMpNBtEePEXiF4JBKHRFawIA/8zlo=";
      # Named in reference to 2.8.1, but actually rebased onto
      # 2.9.1-alpha1, awaiting upstream merge.
      rev = "fix-2.8.1-build-errors";
    };

    buildInputs = old.buildInputs ++ [ prev.webkitgtk_4_0 ];

    # Remove old patches, since every change necessary is
    # committed to the branch.
    patches = [ ];

    # Upstream will likely go with the route of deleting the
    # Find-module for Eigen3 rather than using the updated one
    # from my branch. Let's do the same here for 1-1 parity with
    # what upstream is expected to look like in the next alpha.
    prePatch = old.prePatch + ''
      rm cmake/modules/FindEigen3.cmake
    '';

    cmakeFlags = old.cmakeFlags ++ [
      "-DSLIC3R_BUILD_TESTS=0"
    ];
  });
}
```
