From: "Whovian9369" <Whovian9369@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `llvmPackages_17.clang`: `clang` 17 cannot locate C++ std headers
Date: Sun, 16 Jun 2024 08:41:35 +0000
Message-ID: <273875.c2171264397@nixpkgs.nixlore.dev>
In-Reply-To: <273875@nixpkgs.nixlore.dev>
References: <273875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273875#issuecomment-2171264397
X-GitHub-Login: Whovian9369
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested this, and it seems to still be occurring when using: `llvmPackages_18.stdenv.mkDerivation`, `nativeBuildInputs = [ cmake ninja clang_18  ];`

Said log: [27naig5iqc1d71hss2ybghd2lxg3sx9k-redumper-git-371.drv.log](https://github.com/user-attachments/files/15857158/27naig5iqc1d71hss2ybghd2lxg3sx9k-redumper-git-371.drv.log)

  Click to open derivation used for testing:```nix
{
  lib,
  fetchFromGitHub,
  cmake,
  ninja,
  build_type ? "Release",

  llvmPackages_18,
  clang_18
}:

llvmPackages_18.stdenv.mkDerivation rec {
  pname = "redumper-git";
  version = "371";

  src = fetchFromGitHub {
    owner = "superg";
    repo = "redumper";
    rev = "f52fd2e5617e27f281c2ae23f8e8cd14dc49f2a7";
    hash = "sha256-n2XPMSEQvSPGATHSW1QrBUTnmTJvTt1N5l1VubtH4R8=";
  };

  nativeBuildInputs = [
    cmake
    ninja
    clang_18 # Should alias to `llvmPackages_18.clang`
  ];

  cmakeFlags = [
    "-DCMAKE_BUILD_WITH_INSTALL_RPATH=ON"
    "-DREDUMPER_CLANG_LINK_OPTIONS=-static"
    "-DREDUMPER_VERSION_BUILD=${version}"
  ];


  meta = {
    description = "Low level CD dumper utility";
    homepage = "https://github.com/superg/redumper";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [  ];
    mainProgram = "redumper";
    platforms = lib.platforms.all;
  };
}
  ```
