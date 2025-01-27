From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [24.11] Backport Linux 6.13 module fixes, set `latest` back to 6.13
Date: Mon, 27 Jan 2025 08:09:10 +0000
Message-ID: <376651.c2615077444@nixpkgs.nixlore.dev>
In-Reply-To: <376651@nixpkgs.nixlore.dev>
References: <376651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376651#issuecomment-2615077444
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which nixpkgs rev are you on?
Tried reproducing with

```nix
with import ./. {};

linuxKernel.packages.linux_6_13.callPackage (
{ lib, stdenv, fetchFromGitHub, kernel }:
let
  version = "0.1.5";
  sha256 = "Kh34suuoCLSBZH64EzqgIMJHjRVowmL94MEhHgx4GNg=";
in
stdenv.mkDerivation {
  name = "applesmc-next-${version}-${kernel.version}";

  passthru.moduleName = "applesmc-next";

  src = fetchFromGitHub {
    owner = "c---";
    repo = "applesmc-next";
    rev = version;
    inherit sha256;
  };

  nativeBuildInputs = kernel.moduleBuildDependencies;

  setSourceRoot = ''
    export sourceRoot=$(pwd)/source
  '';

  makeFlags = kernel.moduleMakeFlags ++ [
    "-C"
    "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
    "M=$(sourceRoot)"
  ];

  buildFlags = [ "modules" ];
  installFlags = [ "INSTALL_MOD_PATH=${placeholder "out"}" ];
  installTargets = [ "modules_install" ];

  meta = with lib; {
    description = "Patches to the Linux kernel that allow setting battery charge thresholds on Intel Apple devices.";
    homepage = "https://github.com/c---/applesmc-next";
    license = licenses.gpl2Plus;
    #maintainers = [ maintainers.c-- ];
    platforms = platforms.linux;
  };
}) {}
```

but this evaluates on both master and 24.11 (commit e7d1ad8950c9c4d3f17626b5a44965b26ca1a44a).
