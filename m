From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago: Migrate to new CUDA modules
Date: Fri, 31 Jan 2025 11:50:42 +0000
Message-ID: <377652.c2627024517@nixpkgs.nixlore.dev>
In-Reply-To: <377652@nixpkgs.nixlore.dev>
References: <377652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377652#issuecomment-2627024517
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command:
```
nixpkgs-review pr 377652 --extra-nixpkgs-config {
  cudaSupport = true;

  # Fat builds are cached by nix-community:
  # cudaCapabilities = [
  #   "7.0"
  #   "8.0"
  #   "8.6"
  # ];
  # cudaEnableForwardCompat = false;

  allowUnfreePredicate =
    p:
    builtins.all (
      license:
      license.free
      || builtins.elem license.shortName [
        "CUDA EULA"
        "cuDNN EULA"
        "cuTENSOR EULA"
        "NVidia OptiX EULA"
      ]
    ) (if builtins.isList p.meta.license then p.meta.license else [ p.meta.license ]);
  permittedInsecurePackages = [
    "electron-24.8.6"
    "zotero-6.0.27"
  ];
}'
```
