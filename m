From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/35] nix-store-gcs-proxy: move to by-name
Date: Thu, 25 Jul 2024 20:39:41 +0000
Message-ID: <329997.patch.31e5e88a9334@nixpkgs.nixlore.dev>
In-Reply-To: <329997@nixpkgs.nixlore.dev>
References: <329997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329997/commits/31e5e88a9334a2e180ca0369bf481c8a1709f94e
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ni/nix-store-gcs-proxy/package.nix        | 25 +++++++++++++++++++
 .../tools/nix/nix-store-gcs-proxy/default.nix | 25 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 25 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/by-name/ni/nix-store-gcs-proxy/package.nix
 delete mode 100644 pkgs/tools/nix/nix-store-gcs-proxy/default.nix

diff --git a/pkgs/by-name/ni/nix-store-gcs-proxy/package.nix b/pkgs/by-name/ni/nix-store-gcs-proxy/package.nix
new file mode 100644
index 000000000000..158e8e6056a2
--- /dev/null
+++ b/pkgs/by-name/ni/nix-store-gcs-proxy/package.nix
@@ -0,0 +1,25 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+buildGoModule rec {
+  pname = "nix-store-gcs-proxy";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "tweag";
+    repo = "nix-store-gcs-proxy";
+    rev = "v${version}";
+    sha256 = "0804p65px4wd7gzxggpdxsazkd1hbz1p15zzaxf9ygc6sh26ncln";
+  };
+
+  vendorHash = "sha256-Bm3yFzm2LXOPYWQDk/UBusV0lPfc/BCKIb3pPlWgDFo=";
+
+  ldflags = [ "-s" "-w" ];
+
+  meta = {
+    description = "HTTP nix store that proxies requests to Google Storage";
+    mainProgram = "nix-store-gcs-proxy";
+    homepage = "https://github.com/tweag/nix-store-gcs-proxy";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ zimbatm ];
+  };
+}
+
diff --git a/pkgs/tools/nix/nix-store-gcs-proxy/default.nix b/pkgs/tools/nix/nix-store-gcs-proxy/default.nix
deleted file mode 100644
index 158e8e6056a2..000000000000
--- a/pkgs/tools/nix/nix-store-gcs-proxy/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-buildGoModule rec {
-  pname = "nix-store-gcs-proxy";
-  version = "0.1.0";
-
-  src = fetchFromGitHub {
-    owner = "tweag";
-    repo = "nix-store-gcs-proxy";
-    rev = "v${version}";
-    sha256 = "0804p65px4wd7gzxggpdxsazkd1hbz1p15zzaxf9ygc6sh26ncln";
-  };
-
-  vendorHash = "sha256-Bm3yFzm2LXOPYWQDk/UBusV0lPfc/BCKIb3pPlWgDFo=";
-
-  ldflags = [ "-s" "-w" ];
-
-  meta = {
-    description = "HTTP nix store that proxies requests to Google Storage";
-    mainProgram = "nix-store-gcs-proxy";
-    homepage = "https://github.com/tweag/nix-store-gcs-proxy";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ zimbatm ];
-  };
-}
-
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5cac9bed5564..6ccc8e840321 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -40141,8 +40141,6 @@ with pkgs;
 
   verifpal = callPackage ../tools/security/verifpal { };
 
-  nix-store-gcs-proxy = callPackage ../tools/nix/nix-store-gcs-proxy { };
-
   weasis = callPackage ../by-name/we/weasis/package.nix {
     jre = jdk21;
   };
