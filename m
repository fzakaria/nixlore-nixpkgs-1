From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] s0ix-selftest-tool: move to by-name
Date: Sun, 05 May 2024 22:47:40 +0000
Message-ID: <309396.patch.0dc23f226c25@nixpkgs.nixlore.dev>
In-Reply-To: <309396@nixpkgs.nixlore.dev>
References: <309396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309396/commits/0dc23f226c2557dd1444c1d082d2f93a728316ff
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/s0/s0ix-selftest-tool/package.nix | 74 +++++++++++++++++++
 .../system/s0ix-selftest-tool/default.nix     | 74 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 74 insertions(+), 76 deletions(-)
 create mode 100644 pkgs/by-name/s0/s0ix-selftest-tool/package.nix
 delete mode 100644 pkgs/tools/system/s0ix-selftest-tool/default.nix

diff --git a/pkgs/by-name/s0/s0ix-selftest-tool/package.nix b/pkgs/by-name/s0/s0ix-selftest-tool/package.nix
new file mode 100644
index 000000000000..89b5c104aa98
--- /dev/null
+++ b/pkgs/by-name/s0/s0ix-selftest-tool/package.nix
@@ -0,0 +1,74 @@
+{
+  acpica-tools,
+  bc,
+  coreutils,
+  fetchFromGitHub,
+  gawk,
+  gnugrep,
+  gnused,
+  linuxPackages,
+  lib,
+  pciutils,
+  powertop,
+  makeWrapper,
+  stdenv,
+  unstableGitUpdater,
+  util-linux,
+  xorg,
+  xxd,
+}:
+
+let
+  deps = [
+    acpica-tools
+    bc
+    coreutils
+    gawk
+    gnugrep
+    gnused
+    linuxPackages.turbostat
+    pciutils
+    powertop
+    util-linux
+    xorg.xset
+    xxd
+  ];
+in
+stdenv.mkDerivation {
+  pname = "s0ix-selftest-tool";
+  version = "0-unstable-2024-02-07";
+
+  src = fetchFromGitHub {
+    owner = "intel";
+    repo = "S0ixSelftestTool";
+    rev = "c12ae3ea611812547e09bb755dd015dd969b664c";
+    hash = "sha256-9O72TxlLrkQbt80izWdbLQt9OW/4Aq1p4RuQoD2yQ5E=";
+  };
+
+  # don't use the bundled turbostat binary
+  postPatch = ''
+    substituteInPlace s0ix-selftest-tool.sh --replace '"$DIR"/turbostat' 'turbostat'
+  '';
+
+  nativeBuildInputs = [ makeWrapper ];
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm555 s0ix-selftest-tool.sh "$out/bin/s0ix-selftest-tool"
+    wrapProgram "$out/bin/s0ix-selftest-tool" --prefix PATH : ${lib.escapeShellArg deps}
+    runHook postInstall
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = with lib; {
+    homepage = "https://github.com/intel/S0ixSelftestTool";
+    description = "A tool for testing the S2idle path CPU Package C-state and S0ix failures";
+    license = licenses.gpl2Only;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ adamcstephens ];
+    mainProgram = "s0ix-selftest-tool";
+  };
+}
diff --git a/pkgs/tools/system/s0ix-selftest-tool/default.nix b/pkgs/tools/system/s0ix-selftest-tool/default.nix
deleted file mode 100644
index 89b5c104aa98..000000000000
--- a/pkgs/tools/system/s0ix-selftest-tool/default.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{
-  acpica-tools,
-  bc,
-  coreutils,
-  fetchFromGitHub,
-  gawk,
-  gnugrep,
-  gnused,
-  linuxPackages,
-  lib,
-  pciutils,
-  powertop,
-  makeWrapper,
-  stdenv,
-  unstableGitUpdater,
-  util-linux,
-  xorg,
-  xxd,
-}:
-
-let
-  deps = [
-    acpica-tools
-    bc
-    coreutils
-    gawk
-    gnugrep
-    gnused
-    linuxPackages.turbostat
-    pciutils
-    powertop
-    util-linux
-    xorg.xset
-    xxd
-  ];
-in
-stdenv.mkDerivation {
-  pname = "s0ix-selftest-tool";
-  version = "0-unstable-2024-02-07";
-
-  src = fetchFromGitHub {
-    owner = "intel";
-    repo = "S0ixSelftestTool";
-    rev = "c12ae3ea611812547e09bb755dd015dd969b664c";
-    hash = "sha256-9O72TxlLrkQbt80izWdbLQt9OW/4Aq1p4RuQoD2yQ5E=";
-  };
-
-  # don't use the bundled turbostat binary
-  postPatch = ''
-    substituteInPlace s0ix-selftest-tool.sh --replace '"$DIR"/turbostat' 'turbostat'
-  '';
-
-  nativeBuildInputs = [ makeWrapper ];
-  dontConfigure = true;
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-    install -Dm555 s0ix-selftest-tool.sh "$out/bin/s0ix-selftest-tool"
-    wrapProgram "$out/bin/s0ix-selftest-tool" --prefix PATH : ${lib.escapeShellArg deps}
-    runHook postInstall
-  '';
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = with lib; {
-    homepage = "https://github.com/intel/S0ixSelftestTool";
-    description = "A tool for testing the S2idle path CPU Package C-state and S0ix failures";
-    license = licenses.gpl2Only;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ adamcstephens ];
-    mainProgram = "s0ix-selftest-tool";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1e09e4f57092..944d26a2ef9e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2025,8 +2025,6 @@ with pkgs;
 
   ronin = callPackage ../tools/security/ronin { };
 
-  s0ix-selftest-tool = callPackage ../tools/system/s0ix-selftest-tool { };
-
   scarab = callPackage ../tools/games/scarab { };
 
   sdbus-cpp = callPackage ../development/libraries/sdbus-cpp { };
