From: "alper-han" <alper-han@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.r8125: 9.014.01 -> 9.015.00
Date: Fri, 28 Feb 2025 14:35:43 +0000
Message-ID: <385800.c2690799962@nixpkgs.nixlore.dev>
In-Reply-To: <385800@nixpkgs.nixlore.dev>
References: <385800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385800#issuecomment-2690799962
X-GitHub-Login: alper-han
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just my 2 cents: would it be better if we use r8125 from a more trusted source (e.g. Debian's gitlab: https://salsa.debian.org/debian/r8125) to lower the risk of supply-chain attacks?

Yes, it might actually be better, but we need to get the maintainer's opinion.

If he agrees to it, I'll make the necessary arrangements.
I don't think it's very important to change the repo.
The change I made to the code was the maintainer's new github address.



```nix
{
  stdenv,
  lib,
  fetchFromGitLab,
  kernel,
}:

stdenv.mkDerivation rec {
  pname = "r8125";
  version = "9.015.00";

  src = fetchFromGitLab {
    domain = "salsa.debian.org";
    owner = "debian";
    repo = "r8125";
    rev = "upstream/${version}";
    sha256 = "sha256-RA7rvvF2Ngeu+hSACBbKfAJgLbPqhaXG14DH2NmztTE=";
  };

  hardeningDisable = [ "pic" ];

  nativeBuildInputs = kernel.moduleBuildDependencies;

  preBuild = ''
    substituteInPlace src/Makefile --replace "BASEDIR :=" "BASEDIR ?="
    substituteInPlace src/Makefile --replace "modules_install" "INSTALL_MOD_PATH=$out modules_install"
  '';

  makeFlags = [
    "BASEDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}"
  ];

  buildFlags = [ "modules" ];

  installPhase = ''
    mkdir -p $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/net/ethernet/realtek
    cp src/r8125.ko $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/net/ethernet/realtek/
  '';

  meta = {
    homepage = "https://salsa.debian.org/debian/r8125";
    description = "Realtek r8125 2.5G Ethernet driver";
    license = lib.licenses.gpl2Plus;
    platforms = lib.platforms.linux;
    maintainers = [ lib.maintainers.peelz ];
  };
}
