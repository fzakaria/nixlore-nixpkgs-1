From: "Alexander Shpilkin" <ashpilkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] der-ascii: 0.3.0 -> 0.4.0
Date: Fri, 20 Sep 2024 17:47:56 +0000
Message-ID: <343312.patch.9bb0a0625e44@nixpkgs.nixlore.dev>
In-Reply-To: <343312@nixpkgs.nixlore.dev>
References: <343312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343312/commits/9bb0a0625e4414b9be01af0dd190da293a9af66a
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/der-ascii/package.nix     | 27 +++++++++++++++++++++++
 pkgs/tools/security/der-ascii/default.nix | 27 -----------------------
 pkgs/top-level/all-packages.nix           |  2 --
 3 files changed, 27 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/by-name/de/der-ascii/package.nix
 delete mode 100644 pkgs/tools/security/der-ascii/default.nix

diff --git a/pkgs/by-name/de/der-ascii/package.nix b/pkgs/by-name/de/der-ascii/package.nix
new file mode 100644
index 000000000000..bb6b743af5bd
--- /dev/null
+++ b/pkgs/by-name/de/der-ascii/package.nix
@@ -0,0 +1,27 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "der-ascii";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-lCA2p9O4ijpDPJZhiGIYhfM3JeU9zgiosNFpHfa2MoY=";
+  };
+  vendorHash = null;
+
+  ldflags = [ "-s" "-w" ];
+
+  meta = with lib; {
+    description = ''
+      A small human-editable language to emit DER or BER encodings of ASN.1
+      structures and malformed variants of them
+    '';
+    homepage = "https://github.com/google/der-ascii";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ alexshpilkin cpu hawkw ];
+    mainProgram = "ascii2der"; # has stable output, unlike its inverse
+  };
+}
diff --git a/pkgs/tools/security/der-ascii/default.nix b/pkgs/tools/security/der-ascii/default.nix
deleted file mode 100644
index 28cab27731b1..000000000000
--- a/pkgs/tools/security/der-ascii/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-buildGoModule rec {
-  pname = "der-ascii";
-  version = "0.3.0";
-
-  src = fetchFromGitHub {
-    owner = "google";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-LgxGSZQNxwx08mK9G8mSuBFTOd3pC1mvz3Wz7Y+6XR4=";
-  };
-  vendorHash = null;
-
-  ldflags = [ "-s" "-w" ];
-
-  meta = with lib; {
-    description = ''
-      A small human-editable language to emit DER or BER encodings of ASN.1
-      structures and malformed variants of them
-    '';
-    homepage = "https://github.com/google/der-ascii";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ alexshpilkin cpu hawkw ];
-    mainProgram = "ascii2der"; # has stable output, unlike its inverse
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ed2192dd8e0f..db042879d20a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7133,8 +7133,6 @@ with pkgs;
 
   deluge-2_x = deluge;
 
-  der-ascii = callPackage ../tools/security/der-ascii { };
-
   desktop-file-utils = callPackage ../tools/misc/desktop-file-utils { };
 
   dfc  = callPackage ../tools/system/dfc { };
