From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11-565.77-6.13
Date: Wed, 22 Jan 2025 12:57:19 +0000
Message-ID: <375730.c2607180897@nixpkgs.nixlore.dev>
In-Reply-To: <375730@nixpkgs.nixlore.dev>
References: <375730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375730#issuecomment-2607180897
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think a patch exists already to get this working...https://gitlab.manjaro.org/packages/extra/linux613-extramodules/nvidia/-/blob/main/kernel-6.13.patch

Patch does not fix the build failure

> Anyone know how I can use this patch manually in my local config while we wait for a fix to in the nixpkgs repo?

use mkDriver

default.nix
```nix
let
  nixpkgs = import ./. {
    overlays = [];
    config = {
      allowUnfree = true;
    };
  };
in
nixpkgs.linuxKernel.packages.linux_6_13.nvidiaPackages.mkDriver  {
  version = "565.77";
  sha256_64bit = "sha256-CnqnQsRrzzTXZpgkAtF7PbH9s7wbiTRNcM0SPByzFHw=";
  sha256_aarch64 = "sha256-LSAYUnhfnK3rcuPe1dixOwAujSof19kNOfdRHE7bToE=";
  openSha256 = "sha256-Fxo0t61KQDs71YA8u7arY+503wkAc1foaa51vi2Pl5I=";
  settingsSha256 = "sha256-VUetj3LlOSz/LB+DDfMCN34uA4bNTTpjDrb6C6Iwukk=";
  persistencedSha256 = "sha256-wnDjC099D8d9NJSp9D0CbsL+vfHXyJFYYgU3CwcqKww=";
  patchesOpen = [(
    nixpkgs.fetchpatch {
      url = "https://gitlab.manjaro.org/packages/extra/linux613-extramodules/nvidia/-/raw/main/kernel-6.13.patch";
      hash = "sha256-C21kymMJT/C2kuUXnOyqwLPzpas4/6CAXTllL24i8ic=";
    }
  )];
}

```
