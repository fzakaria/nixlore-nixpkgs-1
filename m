From: "gusgibbon" <gusgibbon@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openfoam-org: init at 12
Date: Tue, 23 Jul 2024 22:53:45 +0000
Message-ID: <329527.patch.4a345ab9447f@nixpkgs.nixlore.dev>
In-Reply-To: <329527@nixpkgs.nixlore.dev>
References: <329527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329527/commits/4a345ab9447fc3d6d1cef3c58b7633e6c0ed0726
X-GitHub-Login: gusgibbon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openfoam-org/package.nix | 121 +++++++++++++++++++++++
 1 file changed, 121 insertions(+)
 create mode 100644 pkgs/by-name/op/openfoam-org/package.nix

diff --git a/pkgs/by-name/op/openfoam-org/package.nix b/pkgs/by-name/op/openfoam-org/package.nix
new file mode 100644
index 000000000000..cb8adbd10ca6
--- /dev/null
+++ b/pkgs/by-name/op/openfoam-org/package.nix
@@ -0,0 +1,121 @@
+{
+  stdenv,
+  bash,
+  m4,
+  flex,
+  bison,
+  fftw,
+  gnumake,
+  mpi,
+  scotch,
+  boost,
+  cgal,
+  zlib,
+  fetchFromGitHub,
+  lib,
+  trilinos-mpi,
+  nix-update-script,
+}:
+stdenv.mkDerivation {
+  pname = "openfoam-org";
+  version = "12";
+  src = fetchFromGitHub {
+    owner = "OpenFOAM";
+    repo = "OpenFOAM-12";
+    rev = "refs/tags/version-12";
+    hash = "sha256-++WRLffDiFeYo5Fv3zBjgmV+PqwYTTtuvqjx4iKF5RI=";
+  };
+  meta = with lib; {
+    description = "Open source computational fluid dynamics toolkit";
+    homepage = "https://github.com/OpenFOAM/OpenFOAM-12";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ gusgibbon ];
+    platforms = with platforms; [ "x86_64-linux" ];
+  };
+  passthru.updateScript = nix-update-script { };
+  nativeBuildInputs = [
+    gnumake
+    bash
+    m4
+    flex
+    bison
+  ];
+  buildInputs = [
+    fftw
+    mpi.dev
+    scotch
+    boost
+    cgal
+    zlib
+    trilinos-mpi
+  ];
+  sourceRoot = ".";
+  patchPhase = ''
+    runHook prePatch
+
+    mkdir -p builduser/OpenFOAM
+    mkdir -p builduser/.OpenFOAM
+    export HOME=$(pwd)/builduser
+    mv source builduser/OpenFOAM/OpenFOAM-12
+    mkdir -p builduser/OpenFOAM/OpenFOAM-12/paraviewout
+
+    set +e
+    for f in \
+        $HOME/OpenFOAM/OpenFOAM-12/wmake/scripts/* \
+        $HOME/OpenFOAM/OpenFOAM-12/wmake/*
+    do
+      substituteInPlace $f --replace-quiet /bin/bash ${bash}/bin/bash
+    done
+    set -e
+
+    rm $HOME/OpenFOAM/OpenFOAM-12/etc/config.sh/bash_completion
+    touch $HOME/OpenFOAM/OpenFOAM-12/etc/config.sh/bash_completion
+
+    echo "set +e" | cat $HOME/OpenFOAM/OpenFOAM-12/etc/bashrc > tmp
+    rm $HOME/OpenFOAM/OpenFOAM-12/etc/bashrc
+    mv tmp $HOME/OpenFOAM/OpenFOAM-12/etc/bashrc
+
+    echo "set +e" | cat $HOME/OpenFOAM/OpenFOAM-12/Allwmake > tmp
+    rm $HOME/OpenFOAM/OpenFOAM-12/Allwmake
+    mv tmp $HOME/OpenFOAM/OpenFOAM-12/Allwmake
+
+    alias wmRefresh="placeholder"
+    chmod +x $HOME/OpenFOAM/OpenFOAM-12/Allwmake
+    chmod +x $HOME/OpenFOAM/OpenFOAM-12/applications/utilities/postProcessing/graphics/PVReaders/Allwmake
+    touch $HOME/.OpenFOAM/prefs.sh
+
+    runHook postPatch
+  '';
+  configurePhase = ''
+    runHook preConfigure
+
+    echo "export ZOLTAN_TYPE=system" >> $HOME/.OpenFOAM/prefs.sh
+    echo "export SCOTCH_TYPE=system" >> $HOME/.OpenFOAM/prefs.sh
+
+    runHook postConfigure
+  '';
+  buildPhase = ''
+    runHook preBuild
+
+    cd $HOME/OpenFOAM/OpenFOAM-12
+    source ./etc/bashrc
+    ./Allwmake -j $NIX_BUILD_CORES -q
+
+    runHook postBuild
+  '';
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/opt/OpenFOAM-12
+
+    cp -r bin $out/opt/OpenFOAM-12
+    cp -r platforms $out/opt/OpenFOAM-12
+    cp -r etc $out/opt/OpenFOAM-12
+    cp -r applications $out/opt/OpenFOAM-12
+    cp -r src $out/opt/OpenFOAM-12
+    cp -r doc $out/opt/OpenFOAM-12
+    cp -r tutorials $out/opt/OpenFOAM-12
+
+    runHook postInstall
+  '';
+}
