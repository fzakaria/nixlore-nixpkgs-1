From: "xrelkd" <46590321+xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sniffglue: add missing `meta.mainProgram` value
Date: Fri, 02 Feb 2024 09:59:04 +0000
Message-ID: <285766.patch.2ab6244451da@nixpkgs.nixlore.dev>
In-Reply-To: <285766@nixpkgs.nixlore.dev>
References: <285766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285766/commits/2ab6244451da1ccdbfe3912946d9bf4a0fc371ec
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/sniffglue/package.nix       | 39 +++++++++++++++++++++
 pkgs/tools/networking/sniffglue/default.nix | 38 --------------------
 pkgs/top-level/all-packages.nix             |  2 --
 3 files changed, 39 insertions(+), 40 deletions(-)
 create mode 100644 pkgs/by-name/sn/sniffglue/package.nix
 delete mode 100644 pkgs/tools/networking/sniffglue/default.nix

diff --git a/pkgs/by-name/sn/sniffglue/package.nix b/pkgs/by-name/sn/sniffglue/package.nix
new file mode 100644
index 000000000000..eb7cff5b7a8e
--- /dev/null
+++ b/pkgs/by-name/sn/sniffglue/package.nix
@@ -0,0 +1,39 @@
+{ lib
+, fetchFromGitHub
+, libpcap
+, libseccomp
+, pkg-config
+, rustPlatform
+, stdenv
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "sniffglue";
+  version = "0.16.0";
+
+  src = fetchFromGitHub {
+    owner = "kpcyrd";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-MOw0WBdpo6dYXsjbUrqoIJl/sjQ4wSAcm4dPxDgTYgY=";
+  };
+
+  cargoHash = "sha256-vnfviiXJ4L/j5M3N+LegOIvLuD6vYJB1QeBgZJVfDnI=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    libpcap
+  ] ++ lib.optionals stdenv.isLinux [
+    libseccomp
+  ];
+
+  meta = with lib; {
+    description = "Secure multithreaded packet sniffer";
+    homepage = "https://github.com/kpcyrd/sniffglue";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ xrelkd ];
+    platforms = platforms.linux ++ platforms.darwin;
+    mainProgram = "sniffglue";
+  };
+}
diff --git a/pkgs/tools/networking/sniffglue/default.nix b/pkgs/tools/networking/sniffglue/default.nix
deleted file mode 100644
index a17ecad26066..000000000000
--- a/pkgs/tools/networking/sniffglue/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{ lib
-, fetchFromGitHub
-, libpcap
-, libseccomp
-, pkg-config
-, rustPlatform
-, stdenv
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "sniffglue";
-  version = "0.16.0";
-
-  src = fetchFromGitHub {
-    owner = "kpcyrd";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-MOw0WBdpo6dYXsjbUrqoIJl/sjQ4wSAcm4dPxDgTYgY=";
-  };
-
-  cargoHash = "sha256-vnfviiXJ4L/j5M3N+LegOIvLuD6vYJB1QeBgZJVfDnI=";
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    libpcap
-  ] ++ lib.optionals stdenv.isLinux [
-    libseccomp
-  ];
-
-  meta = with lib; {
-    description = "Secure multithreaded packet sniffer";
-    homepage = "https://github.com/kpcyrd/sniffglue";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ xrelkd ];
-    platforms = platforms.linux ++ platforms.darwin;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e241c19a712f..2613d87c4de5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13321,8 +13321,6 @@ with pkgs;
 
   snmpcheck = callPackage ../tools/networking/snmpcheck { };
 
-  sniffglue = callPackage ../tools/networking/sniffglue { };
-
   snobol4 = callPackage ../development/interpreters/snobol4 { };
 
   snort = callPackage ../applications/networking/ids/snort { };
