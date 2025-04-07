From: "wadsaek" <wadsaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11-565.77-6.14
Date: Mon, 07 Apr 2025 16:24:44 +0000
Message-ID: <396716.c2783926813@nixpkgs.nixlore.dev>
In-Reply-To: <396716@nixpkgs.nixlore.dev>
References: <396716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396716#issuecomment-2783926813
X-GitHub-Login: wadsaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i had a similar issue on unstable with
```nix
hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.mkDriver {
  version = "570.86.16"; # use new 570 drivers
  sha256_64bit = "sha256-RWPqS7ZUJH9JEAWlfHLGdqrNlavhaR1xMyzs8lJhy9U=";
  openSha256 = "sha256-DuVNA63+pJ8IB7Tw2gM4HbwlOh1bcDg2AN2mbEU9VPE=";
  settingsSha256 = "sha256-9rtqh64TyhDF5fFAYiWl3oDHzKJqyOW3abpcf2iNRT8=";
  usePersistenced = false;
};
```

switching to this fixed the problem, so i guess it's a backwards compatibility issue
```nix
hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.stable;
```

also, this did work on Linux zen 6.13.7
