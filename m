From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Backport to Stable: linuxPackages.nvidiaPackages.latest: 570.153.02 -> 575.64.03
Date: Mon, 07 Jul 2025 20:18:27 +0000
Message-ID: <423245.c3046410013@nixpkgs.nixlore.dev>
In-Reply-To: <423245@nixpkgs.nixlore.dev>
References: <423245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423245#issuecomment-3046410013
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally I wouldnt be comfortable backporting this to stable. Updating the driver practically guarantees problems with in-place upgrades and this is also a major upgrade, so you'd potentially get different driver behavior for stable users.

When people explicitly need a version for their personal system, I'd recommend copying the attributes from the drivers on unstable and passing them to `boot.kernelPackages.nvidiaPackages.mkDriver`:
```nix
hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.mkDriver {
  version = "575.64.03";
  sha256_64bit = "sha256-S7eqhgBLLtKZx9QwoGIsXJAyfOOspPbppTHUxB06DKA=";
  sha256_aarch64 = "sha256-s2Jm2wjdmXZ2hPewHhi6hmd+V1YQ+xmVxRWBt68mLUQ=";
  openSha256 = "sha256-SAl1+XH4ghz8iix95hcuJ/EVqt6ylyzFAao0mLeMmMI=";
  settingsSha256 = "sha256-o8rPAi/tohvHXcBV+ZwiApEQoq+ZLhCMyHzMxIADauI=";
  persistencedSha256 = "sha256-/3OAZx8iMxQLp1KD5evGXvp0nBvWriYapMwlMSc57h8=";
};
```
