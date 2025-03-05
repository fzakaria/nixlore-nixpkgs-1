From: "nmouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] intel-npu-driver: init at 1.26.0
Date: Wed, 05 Mar 2025 02:53:57 +0000
Message-ID: <382756.c2699635207@nixpkgs.nixlore.dev>
In-Reply-To: <382756@nixpkgs.nixlore.dev>
References: <382756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382756#issuecomment-2699635207
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The driver proposed in #348739 seems to solve some of the issues that were pointed out.

It has just one file for both the driver and the firmware: `pkgs/by-name/in/intel-npu-driver/package.nix`

```
{ pkgs, ... }:
pkgs.stdenv.mkDerivation rec {
  pname = "intel-npu-driver";
  version = "1.13.0";

  src = pkgs.fetchFromGitHub {
    fetchSubmodules = true;
    fetchLFS = true;
    owner = "intel";
    repo = "linux-npu-driver";
    rev = "v${version}";
    hash = "sha256-+WPJrxwUT0UwU8VpJ4Wnmu/hLkdCDwiidGQwjl1Nvxk=";
  };
  outputs = [ "out" "firmware" ];
  postPatch = ''
    substituteInPlace firmware/CMakeLists.txt \
      --replace-fail "DESTINATION /lib/firmware/updates/intel/vpu/" \
      "DESTINATION $firmware/lib/firmware/intel/vpu/"
  '';
  nativeBuildInputs = [ pkgs.cmake ];
  buildInputs = with pkgs; [
    udev
    boost
    openssl
    level-zero
  ];
  meta = {
    description = "Intel NPU (Neural Processing Unit) Driver";
    homepage = "https://github.com/intel/linux-npu-driver";
    license = pkgs.lib.licenses.mit;
  };
}
```

Which can be enabled from the NixOS configuration as follows:
```
  boot.extraModulePackages = [
    intel-npu-driver
  ];
  hardware.firmware = [
    intel-npu-driver.firmware
  ];
```

With this package, all 91 tests of `npu-kmd-test` are passed:
```
sudo /nix/store/zjzifaa474gbgwkq3yxq7d6rvxig2qyc-intel-npu-driver-1.13.0/bin/npu-kmd-test
```

And 159/160 tests of `npu-umd-test` are passed:
```
LD_LIBRARY_PATH=/nix/store/zjzifaa474gbgwkq3yxq7d6rvxig2qyc-intel-npu-driver-1.13.0/lib/ /nix/store/zjzifaa474gbgwkq3yxq7d6rvxig2qyc-intel-npu-driver-1.13.0/bin/npu-umd-test
``` 

The failing test is expected: [Umd.ConfigurationCheck fails when --config is not provided](https://github.com/intel/linux-npu-driver/blob/main/docs/overview.md).

Hope this information can be helpful!
