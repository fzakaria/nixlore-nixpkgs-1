From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] coeurl: move to by-name and reformat
Date: Sat, 14 Sep 2024 13:27:42 +0000
Message-ID: <341831.patch.9ed27f014e73@nixpkgs.nixlore.dev>
In-Reply-To: <341831@nixpkgs.nixlore.dev>
References: <341831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341831/commits/9ed27f014e73590ccaf87e8c0f573c27f0dd1e62
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coeurl/package.nix            | 47 +++++++++++++++++++
 pkgs/development/libraries/coeurl/default.nix | 38 ---------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 47 insertions(+), 40 deletions(-)
 create mode 100644 pkgs/by-name/co/coeurl/package.nix
 delete mode 100644 pkgs/development/libraries/coeurl/default.nix

diff --git a/pkgs/by-name/co/coeurl/package.nix b/pkgs/by-name/co/coeurl/package.nix
new file mode 100644
index 000000000000..b3a24e910bda
--- /dev/null
+++ b/pkgs/by-name/co/coeurl/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  ninja,
+  pkg-config,
+  meson,
+  libevent,
+  curl,
+  spdlog,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "coeurl";
+  version = "0.3.1";
+
+  src = fetchFromGitLab {
+    domain = "nheko.im";
+    owner = "nheko-reborn";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-NGplM5c/dMGSQbhKeuPOTWL8KsqvMd/76YuwCxnqNNE=";
+  };
+  postPatch = ''
+    substituteInPlace subprojects/curl.wrap --replace '[provides]' '[provide]'
+  '';
+
+  nativeBuildInputs = [
+    ninja
+    pkg-config
+    meson
+  ];
+
+  buildInputs = [
+    libevent
+    curl
+    spdlog
+  ];
+
+  meta = with lib; {
+    description = "Simple async wrapper around CURL for C++";
+    homepage = "https://nheko.im/nheko-reborn/coeurl";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ rnhmjoj ];
+  };
+}
diff --git a/pkgs/development/libraries/coeurl/default.nix b/pkgs/development/libraries/coeurl/default.nix
deleted file mode 100644
index d2cba732fa20..000000000000
--- a/pkgs/development/libraries/coeurl/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitLab
-, ninja
-, pkg-config
-, meson
-, libevent
-, curl
-, spdlog
-}:
-
-stdenv.mkDerivation rec {
-  pname = "coeurl";
-  version = "0.3.1";
-
-  src = fetchFromGitLab {
-    domain = "nheko.im";
-    owner = "nheko-reborn";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-NGplM5c/dMGSQbhKeuPOTWL8KsqvMd/76YuwCxnqNNE=";
-  };
-  postPatch = ''
-    substituteInPlace subprojects/curl.wrap --replace '[provides]' '[provide]'
-  '';
-
-  nativeBuildInputs = [ ninja pkg-config meson ];
-
-  buildInputs = [ libevent curl spdlog ];
-
-  meta = with lib; {
-    description = "Simple async wrapper around CURL for C++";
-    homepage = "https://nheko.im/nheko-reborn/coeurl";
-    license = licenses.mit;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ rnhmjoj ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a5e9c8fc17a4..1bec0857df1a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19180,8 +19180,6 @@ with pkgs;
     protobuf = protobuf_21;
   };
 
-  coeurl = callPackage ../development/libraries/coeurl { };
-
   coercer = callPackage ../tools/security/coercer { };
 
   cogl = callPackage ../development/libraries/cogl {
