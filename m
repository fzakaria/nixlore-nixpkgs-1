From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] wmic-bin: move to pkgs/servers/monitoring/wmic-bin
Date: Sun, 24 Mar 2024 22:43:59 +0000
Message-ID: <298757.patch.d5d83eaed029@nixpkgs.nixlore.dev>
In-Reply-To: <298757@nixpkgs.nixlore.dev>
References: <298757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298757/commits/d5d83eaed02983db9775a65d7b31f293c3d4dd84
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/plugins/wmic-bin.nix | 48 --------------------
 pkgs/servers/monitoring/wmic-bin/default.nix | 48 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +-
 3 files changed, 49 insertions(+), 49 deletions(-)
 delete mode 100644 pkgs/servers/monitoring/plugins/wmic-bin.nix
 create mode 100644 pkgs/servers/monitoring/wmic-bin/default.nix

diff --git a/pkgs/servers/monitoring/plugins/wmic-bin.nix b/pkgs/servers/monitoring/plugins/wmic-bin.nix
deleted file mode 100644
index 64cf171afea1..000000000000
--- a/pkgs/servers/monitoring/plugins/wmic-bin.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{ stdenv, lib, fetchFromGitHub, autoPatchelfHook, popt, libxcrypt-legacy }:
-
-stdenv.mkDerivation rec {
-  pname = "wmic-bin";
-  version = "0.5.0";
-
-  src = fetchFromGitHub {
-    owner = "R-Vision";
-    repo = "wmi-client";
-    rev = version;
-    sha256 = "1w1mdbiwz37wzry1q38h8dyjaa6iggmsb9wcyhhlawwm1vj50w48";
-  };
-
-  buildInputs = [ popt libxcrypt-legacy ];
-
-  nativeBuildInputs = [ autoPatchelfHook ];
-
-  dontConfigure = true;
-  dontBuild = true;
-  doInstallCheck = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 bin/wmic_ubuntu_x64 $out/bin/wmic
-    install -Dm644 -t $out/share/doc/wmic LICENSE README.md
-
-    runHook postInstall
-  '';
-
-  installCheckPhase = ''
-    runHook preInstallCheck
-
-    $out/bin/wmic --help >/dev/null
-
-    runHook postInstallCheck
-  '';
-
-  meta = with lib; {
-    description = "WMI client for Linux (binary)";
-    mainProgram = "wmic";
-    homepage    = "https://www.openvas.org";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license     = licenses.mit;
-    maintainers = with maintainers; [ peterhoeg ];
-    platforms   = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/servers/monitoring/wmic-bin/default.nix b/pkgs/servers/monitoring/wmic-bin/default.nix
new file mode 100644
index 000000000000..64cf171afea1
--- /dev/null
+++ b/pkgs/servers/monitoring/wmic-bin/default.nix
@@ -0,0 +1,48 @@
+{ stdenv, lib, fetchFromGitHub, autoPatchelfHook, popt, libxcrypt-legacy }:
+
+stdenv.mkDerivation rec {
+  pname = "wmic-bin";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "R-Vision";
+    repo = "wmi-client";
+    rev = version;
+    sha256 = "1w1mdbiwz37wzry1q38h8dyjaa6iggmsb9wcyhhlawwm1vj50w48";
+  };
+
+  buildInputs = [ popt libxcrypt-legacy ];
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  dontConfigure = true;
+  dontBuild = true;
+  doInstallCheck = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 bin/wmic_ubuntu_x64 $out/bin/wmic
+    install -Dm644 -t $out/share/doc/wmic LICENSE README.md
+
+    runHook postInstall
+  '';
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    $out/bin/wmic --help >/dev/null
+
+    runHook postInstallCheck
+  '';
+
+  meta = with lib; {
+    description = "WMI client for Linux (binary)";
+    mainProgram = "wmic";
+    homepage    = "https://www.openvas.org";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license     = licenses.mit;
+    maintainers = with maintainers; [ peterhoeg ];
+    platforms   = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ee60ffcc5ec1..2590b94c86de 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38608,7 +38608,7 @@ with pkgs;
 
   hy = with python3Packages; toPythonApplication hy;
 
-  wmic-bin = callPackage ../servers/monitoring/plugins/wmic-bin.nix { };
+  wmic-bin = callPackage ../servers/monitoring/wmic-bin { };
 
   ghc-standalone-archive = callPackage ../os-specific/darwin/ghc-standalone-archive { };
 
