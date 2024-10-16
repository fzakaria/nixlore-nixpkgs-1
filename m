From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glog: 0.6.0 -> 0.7.1
Date: Wed, 16 Oct 2024 09:22:05 +0000
Message-ID: <289608.c2416223967@nixpkgs.nixlore.dev>
In-Reply-To: <289608@nixpkgs.nixlore.dev>
References: <289608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289608#issuecomment-2416223967
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 My take on builds:

Taking as reference `staging-next` (I rebased this PR on it) because it's latest and I have cache for it:

Builds OK:
- arrow-cpp
- ceres-solver
- dwarfs
- mir

Builds with fix:
- `caffe`:
  ```
    # File: pkgs/applications/science/math/caffe/default.nix
  postPatch = ''
    substituteInPlace CMakeLists.txt \
      --replace-fail "# ---[ Flags" \
                     "# ---[ Flags
      add_compile_definitions(GLOG_USE_GLOG_EXPORT)"
    '';
  ```
- trust-store (lomiri.trust-store):
  ```
  # File: pkgs/desktops/lomiri/development/trust-store/default.nix
  postPatch = ''
    sed -i '17i add_compile_definitions(GLOG_USE_GLOG_EXPORT)' CMakeLists.txt
  '';
  ```
- `python3Packages.opensfm`
  - Error:
      > error <glog/logging.h> was not included correctly.
      `staging-next` logs: https://termbin.com/y0uz
  - Fix:
    ```
    # File: pkgs/development/python-modules/opensfm/default.nix
    postPatch = ''
      sed -i '47i add_compile_definitions(GLOG_USE_GLOG_EXPORT)' opensfm/src/CMakeLists.txt
    '';
    ```
Errors on master:
- `python3Packages.opensfm`
  - master error logs: https://termbin.com/5kyp
    > ModuleNotFoundError: No module named 'distutils'
- `gnss-sdr` (depends on `python3Packages.pyqt6`)
  - master error logs: https://termbin.com/ihop
  - staging-next error logs: https://termbin.com/rf1y
    > error: 'LogMessageVoidify' is not a member of 'google'
- `natron`
  - master error logs: https://termbin.com/xi4c
  - staging-next error logs: https://termbin.com/b0mk

Blockers for this PR:
  - Apply `caffe`, `trust-store` fix.
