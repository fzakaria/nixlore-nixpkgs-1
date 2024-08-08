From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sd-mux-ctrl: move to pkgs/by-name
Date: Thu, 08 Aug 2024 02:45:56 +0000
Message-ID: <333140.patch.9e5890af8806@nixpkgs.nixlore.dev>
In-Reply-To: <333140@nixpkgs.nixlore.dev>
References: <333140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333140/commits/9e5890af880607d5ae1a555c0ec0724e2a2eee19
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sd-mux-ctrl/package.nix | 31 +++++++++++++++++++++++++
 pkgs/tools/misc/sd-mux-ctrl/default.nix | 31 -------------------------
 pkgs/top-level/all-packages.nix         |  2 --
 3 files changed, 31 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/by-name/sd/sd-mux-ctrl/package.nix
 delete mode 100644 pkgs/tools/misc/sd-mux-ctrl/default.nix

diff --git a/pkgs/by-name/sd/sd-mux-ctrl/package.nix b/pkgs/by-name/sd/sd-mux-ctrl/package.nix
new file mode 100644
index 000000000000..5b88f6cf5a4b
--- /dev/null
+++ b/pkgs/by-name/sd/sd-mux-ctrl/package.nix
@@ -0,0 +1,31 @@
+{ lib, stdenv, fetchgit, cmake, pkg-config, installShellFiles, libftdi1, popt}:
+
+stdenv.mkDerivation rec {
+  pname = "sd-mux-ctrl-unstable";
+  version = "2020-02-17";
+
+  src = fetchgit {
+    url = "https://git.tizen.org/cgit/tools/testlab/sd-mux";
+    rev = "9dd189d973da64e033a0c5c2adb3d94b23153d94";
+    sha256 = "0fxl8m1zkkyxkc2zi8930m0njfgnd04a22acny6vljnzag2shjvg";
+  };
+
+  nativeBuildInputs = [ cmake pkg-config installShellFiles ];
+
+  buildInputs = [ libftdi1 popt ];
+
+  postInstall = ''
+    install -D -m 644 ../doc/man/sd-mux-ctrl.1 $out/share/man/man1/sd-mux-ctrl.1
+    installShellCompletion --cmd sd-mux-ctrl \
+      --bash ../etc/bash_completion.d/sd-mux-ctrl
+  '';
+
+  meta = with lib; {
+    description = "Tool for controlling multiple sd-mux devices";
+    homepage = "https://wiki.tizen.org/SD_MUX";
+    license = licenses.asl20;
+    maintainers =  with maintainers; [ newam sarcasticadmin ];
+    platforms = platforms.unix;
+    mainProgram = "sd-mux-ctrl";
+  };
+}
diff --git a/pkgs/tools/misc/sd-mux-ctrl/default.nix b/pkgs/tools/misc/sd-mux-ctrl/default.nix
deleted file mode 100644
index 5b88f6cf5a4b..000000000000
--- a/pkgs/tools/misc/sd-mux-ctrl/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ lib, stdenv, fetchgit, cmake, pkg-config, installShellFiles, libftdi1, popt}:
-
-stdenv.mkDerivation rec {
-  pname = "sd-mux-ctrl-unstable";
-  version = "2020-02-17";
-
-  src = fetchgit {
-    url = "https://git.tizen.org/cgit/tools/testlab/sd-mux";
-    rev = "9dd189d973da64e033a0c5c2adb3d94b23153d94";
-    sha256 = "0fxl8m1zkkyxkc2zi8930m0njfgnd04a22acny6vljnzag2shjvg";
-  };
-
-  nativeBuildInputs = [ cmake pkg-config installShellFiles ];
-
-  buildInputs = [ libftdi1 popt ];
-
-  postInstall = ''
-    install -D -m 644 ../doc/man/sd-mux-ctrl.1 $out/share/man/man1/sd-mux-ctrl.1
-    installShellCompletion --cmd sd-mux-ctrl \
-      --bash ../etc/bash_completion.d/sd-mux-ctrl
-  '';
-
-  meta = with lib; {
-    description = "Tool for controlling multiple sd-mux devices";
-    homepage = "https://wiki.tizen.org/SD_MUX";
-    license = licenses.asl20;
-    maintainers =  with maintainers; [ newam sarcasticadmin ];
-    platforms = platforms.unix;
-    mainProgram = "sd-mux-ctrl";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1f022192b559..b3213f4a8bee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12485,8 +12485,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  sd-mux-ctrl = callPackage ../tools/misc/sd-mux-ctrl { };
-
   sd-switch = callPackage ../os-specific/linux/sd-switch { };
 
   sdate = callPackage ../tools/misc/sdate { };
