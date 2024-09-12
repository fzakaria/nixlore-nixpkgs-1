From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] picocom: move to `pkgs/by-name`
Date: Thu, 12 Sep 2024 14:38:24 +0000
Message-ID: <341391.patch.0ac4e0f0083f@nixpkgs.nixlore.dev>
In-Reply-To: <341391@nixpkgs.nixlore.dev>
References: <341391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341391/commits/0ac4e0f0083fa8e94617d4345eb757702282adf2
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picocom/package.nix | 49 +++++++++++++++++++++++++++++
 pkgs/tools/misc/picocom/default.nix | 49 -----------------------------
 pkgs/top-level/all-packages.nix     |  4 ---
 3 files changed, 49 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/by-name/pi/picocom/package.nix
 delete mode 100644 pkgs/tools/misc/picocom/default.nix

diff --git a/pkgs/by-name/pi/picocom/package.nix b/pkgs/by-name/pi/picocom/package.nix
new file mode 100644
index 000000000000..10fc1d7bfa0b
--- /dev/null
+++ b/pkgs/by-name/pi/picocom/package.nix
@@ -0,0 +1,49 @@
+{ lib, stdenv
+, fetchFromGitHub
+, installShellFiles
+, lrzsz
+, darwin
+}:
+
+stdenv.mkDerivation rec {
+  pname = "picocom";
+  # last tagged release is 3.1 but 3.2 is still considered a release
+  version = "3.2a";
+
+  # upstream is quiet as the original author is no longer active since March 2018
+  src = fetchFromGitHub {
+    owner = "npat-efault";
+    repo = "picocom";
+    rev = "1acf1ddabaf3576b4023c4f6f09c5a3e4b086fb8";
+    sha256 = "sha256-cs2bxqZfTbnY5d+VJ257C5hssaFvYup3tBKz68ROnAo=";
+  };
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace '.picocom_history' '.cache/picocom_history'
+
+    substituteInPlace picocom.c \
+      --replace '"rz -vv -E"' '"${lrzsz}/bin/rz -vv -E"' \
+      --replace '"sz -vv"' '"${lrzsz}/bin/sz -vv"'
+  '';
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  buildInputs = lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.IOKit ];
+
+  installPhase = ''
+    install -Dm555 -t $out/bin picocom
+    installManPage picocom.1
+    installShellCompletion --bash bash_completion/picocom
+  '';
+
+  meta = with lib; {
+    description = "Minimal dumb-terminal emulation program";
+    homepage = "https://github.com/npat-efault/picocom/";
+    license = licenses.gpl2Plus;
+    platforms = platforms.unix;
+    mainProgram = "picocom";
+  };
+}
diff --git a/pkgs/tools/misc/picocom/default.nix b/pkgs/tools/misc/picocom/default.nix
deleted file mode 100644
index d8422e3679fd..000000000000
--- a/pkgs/tools/misc/picocom/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{ lib, stdenv
-, fetchFromGitHub
-, installShellFiles
-, lrzsz
-, IOKit
-}:
-
-stdenv.mkDerivation rec {
-  pname = "picocom";
-  # last tagged release is 3.1 but 3.2 is still considered a release
-  version = "3.2a";
-
-  # upstream is quiet as the original author is no longer active since March 2018
-  src = fetchFromGitHub {
-    owner = "npat-efault";
-    repo = "picocom";
-    rev = "1acf1ddabaf3576b4023c4f6f09c5a3e4b086fb8";
-    sha256 = "sha256-cs2bxqZfTbnY5d+VJ257C5hssaFvYup3tBKz68ROnAo=";
-  };
-
-  postPatch = ''
-    substituteInPlace Makefile \
-      --replace '.picocom_history' '.cache/picocom_history'
-
-    substituteInPlace picocom.c \
-      --replace '"rz -vv -E"' '"${lrzsz}/bin/rz -vv -E"' \
-      --replace '"sz -vv"' '"${lrzsz}/bin/sz -vv"'
-  '';
-
-  enableParallelBuilding = true;
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  buildInputs = lib.optional stdenv.isDarwin IOKit;
-
-  installPhase = ''
-    install -Dm555 -t $out/bin picocom
-    installManPage picocom.1
-    installShellCompletion --bash bash_completion/picocom
-  '';
-
-  meta = with lib; {
-    description = "Minimal dumb-terminal emulation program";
-    homepage = "https://github.com/npat-efault/picocom/";
-    license = licenses.gpl2Plus;
-    platforms = platforms.unix;
-    mainProgram = "picocom";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c12c64eac07b..5e4cca8e28b1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32589,10 +32589,6 @@ with pkgs;
 
   picard = callPackage ../applications/audio/picard { };
 
-  picocom = callPackage ../tools/misc/picocom {
-    inherit (darwin.apple_sdk.frameworks) IOKit;
-  };
-
   picoloop = callPackage ../applications/audio/picoloop { };
 
   picosnitch = callPackage ../tools/networking/picosnitch { };
