From: "orsolli" <orsolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xmrig-mo: can't enable Cuda backend (libxmrig-cuda.so missing)
Date: Tue, 17 Dec 2024 01:05:36 +0000
Message-ID: <325227.c2547284255@nixpkgs.nixlore.dev>
In-Reply-To: <325227@nixpkgs.nixlore.dev>
References: <325227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325227#issuecomment-2547284255
X-GitHub-Login: orsolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to build the cuda plugin since it's not included by default.
My setup looks something like this:
```nix
    services.xmrig.settings.cuda = {
      enabled = true;
      loader = "${pkgs.callPackage ./cuda-plugin.nix {
        libcuda = "${config.hardware.nvidia.package}/lib/libcuda.so";
      }}/libxmrig-cuda.so";
    };
```
where I have the file `cuda-plugin.nix` as such:
```nix
{ libcuda, cmake, pkgs ? import <nixpkgs> {} }:

let
  version = "6.22.0";
in
pkgs.stdenv.mkDerivation {
  name = "xmrig-cuda";
  version = version;

  src = pkgs.fetchFromGitHub {
    owner = "xmrig";
    repo = "xmrig-cuda";
    rev = "v${version}";
    sha256 = "sha256-AyHqkk9ujY7fJuwLJaI/kiQIQia+RXH1qiQZ6l1pYFU=";
  };

  buildInputs = with pkgs; [
    cmake
    git
    pkgs.cudaPackages.cudatoolkit
    pkgs.gcc8
  ];

  nativeBuildInputs = [ cmake ];

  configurePhase = ''
    mkdir -p build
  '';

  buildPhase = ''
    cd build
    cmake .. -DCUDA_LIB=${libcuda} -DCUDA_TOOLKIT_ROOT_DIR=${pkgs.cudaPackages.cudatoolkit} -DCMAKE_C_COMPILER=${pkgs.gcc8}/bin/gcc
    make -j$(nproc)
  '';

  installPhase = ''
    cp -r /build/source/build $out
  '';

  meta = with pkgs.lib; {
    description = "NVIDIA CUDA plugin for XMRig miner";
    homepage = https://github.com/xmrig/xmrig-cuda;
    license = licenses.mit;
    platforms = platforms.linux;
  };
}
```
Feel free to improve upon it and push it to the nixpkgs repository as a solution to this issue. I did consider doing it myself, but I chickend out because I am fairly new to this nix stuff so I don't know if this has the best interface. But I can tell you this: It's never been easier to upgrade the nvidia driver on a system running xmrig. It just works!

XMR: 89UQjupV1jAfewyHgKkkTgTH7XMu5XTUT57ghYha73doUPvHLknczRjaWc7XVjoomfR4T4N1mHzFTa2gbczGAroAQ4jRVdG
