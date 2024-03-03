From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wivrn: init at 0.10.1
Date: Sun, 03 Mar 2024 17:06:42 +0000
Message-ID: <278126.c1975232213@nixpkgs.nixlore.dev>
In-Reply-To: <278126@nixpkgs.nixlore.dev>
References: <278126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278126#issuecomment-1975232213
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made one for 0.11:
```nix
{ pkgs ? import <nixpkgs> { system = builtins.currentSystem; },
  lib ? pkgs.lib,
}:
let
  vendorMonado = pkgs.monado.overrideAttrs rec {
    version = "57e937383967c7e7b38b5de71297c8f537a2489d";

    src = pkgs.fetchgit {
      url = "https://gitlab.freedesktop.org/monado/monado.git";
      rev = version;
      hash = "sha256-O/Td2WccTr4Fa8U64/lVfnidSIH5t3gWuFXCsEVf7bk=";
    };

    postInstall = ''
      mv src/xrt/compositor/libcomp_main.a $out/lib/libcomp_main.a
    '';
  };
in
pkgs.stdenv.mkDerivation rec {
  pname = "wivrn";
  version = "0.11";

  src = pkgs.fetchFromGitHub {
    owner = "meumeu";
    repo = "wivrn";
    rev = "v${version}";
    hash = "sha256-E48JYhkBVZfb7S/FW0F8RbMtx4GIJwfXfs4KAF3gn8A=";
  };

  nativeBuildInputs = with pkgs; [
    cmake
    pkg-config
    python3
  ];

  buildInputs = with pkgs; [
    avahi
    boost
    cudaPackages.cuda_cudart
    cudaPackages.cuda_nvcc
    cudaPackages.cudatoolkit
    eigen
    ffmpeg
    freetype
    git
    glm
    glslang
    harfbuzz
    libdrm
    libva
    libpulseaudio
    vendorMonado
    nlohmann_json
    onnxruntime
    openxr-loader
    shaderc
    spdlog
    systemd
    udev
    vulkan-headers
    vulkan-loader
    vulkan-tools
    x264
    xorg.libX11
    xorg.libXrandr
  ];

  cmakeFlags = [
    "-DWIVRN_BUILD_CLIENT=OFF"
    "-DCMAKE_BUILD_TYPE=RelWithDebInfo"
    "-DFETCHCONTENT_FULLY_DISCONNECTED=ON"
    "-DFETCHCONTENT_SOURCE_DIR_MONADO=${vendorMonado.src}"
    "-DWIVRN_USE_VAAPI=ON"
    "-DWIVRN_USE_X264=ON"
    "-DWIVRN_USE_NVENC=OFF"
  ];
}
```
- Yes I know it's not formatted properly. This is only for development, I'll properly format it when it works.

I can't figure out how to get it to find -lnvidia-encode in LD so I have it disabled for now.

It needs `services.avahi.publish.userServices = true;`

Currently stuck trying to figure out how to get past:
```
# wivrn-server
WiVRn v0.0.0 starting
Removing stale socket file /run/user/1000/wivrn_comp_ipc
Cannot add service: Not permitted
Cannot commit entry group: Is empty
```
I think a service file needs to be added to Avahi and I can find one in the [source](https://github.com/Meumeu/WiVRn/tree/master/server/dist), however, adding it to `services.avahi.extraServiceFiles` with `wivrn = "${wivrn}/lib/firewalld/services/wivrn.xml";` does not work. The xml file is found at `/nix/store/xxxxxxxxxxxxxxx-wivrn-0.11/lib/firewalld/services/wivrn.xml`

wivrn is `let wivrn = pkgs.unstable.callPackage ../../pkgs/wivrn { }; in`
