From: "Celibistrial" <Celibistrial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: maccel
Date: Fri, 10 Jan 2025 07:37:01 +0000
Message-ID: <372577.c2581968898@nixpkgs.nixlore.dev>
In-Reply-To: <372577@nixpkgs.nixlore.dev>
References: <372577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372577#issuecomment-2581968898
X-GitHub-Login: Celibistrial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My (failed) attempt at packaging the driver
```
{
  stdenv,
  klibcShrunk,
  lib,
  fetchFromGitHub,
  kernel,
}:
stdenv.mkDerivation rec {
  pname = "maccel";
  version = "0.2.1";

  src = fetchFromGitHub {
    owner = "Gnarus-G";
    repo = "maccel";
    rev = "v${version}";
    hash = "sha256-j6rxNGhRRah6RkZc0KORJfwSgpSQONMK2LgZ5WBMWxA=";
  };

  sourceRoot = "source/";
  hardeningDisable = ["pic" "format"];
  prePatch = ''
    substituteInPlace Makefile \
      --replace "sudo" ""
  '';
  nativeBuildInputs = [
    kernel.moduleBuildDependencies
    klibcShrunk
  ];
  makeFlags = [
    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
    "MODULEDIR=$out/lib/modules/${kernel.modDirVersion}/kernel/drivers/usb"
    "DRIVERDIR=${src}/driver/"
    "CC=${stdenv.cc.targetPrefix}gcc"
  ];
  meta = {
    description = "Mouse acceleration driver and kernel module for Linux.";
    homepage = "https://www.maccel.org/";
    license = lib.licenses.gpl2;
    platforms = lib.platforms.linux;
  };
}
```
