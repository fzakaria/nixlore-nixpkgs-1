From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] birdwatcher: migrate to by-name
Date: Sun, 20 Oct 2024 14:48:52 +0000
Message-ID: <350032.patch.694efe2c6156@nixpkgs.nixlore.dev>
In-Reply-To: <350032@nixpkgs.nixlore.dev>
References: <350032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350032/commits/694efe2c615641cebe73506d0d0ebab0a8340236
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/birdwatcher/package.nix | 35 +++++++++++++++++++++++++
 pkgs/servers/birdwatcher/default.nix    | 35 -------------------------
 pkgs/top-level/all-packages.nix         |  2 --
 3 files changed, 35 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/bi/birdwatcher/package.nix
 delete mode 100644 pkgs/servers/birdwatcher/default.nix

diff --git a/pkgs/by-name/bi/birdwatcher/package.nix b/pkgs/by-name/bi/birdwatcher/package.nix
new file mode 100644
index 000000000000..3afde5683c3a
--- /dev/null
+++ b/pkgs/by-name/bi/birdwatcher/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  nixosTests,
+}:
+
+buildGoModule rec {
+  pname = "birdwatcher";
+  version = "2.2.5";
+
+  vendorHash = "sha256-NTD2pnA/GeTn4tXtIFJ227qjRtvBFCjWYZv59Rumc74=";
+
+  src = fetchFromGitHub {
+    owner = "alice-lg";
+    repo = "birdwatcher";
+    rev = version;
+    hash = "sha256-TTU5TYWD/KSh/orDdQnNrQJ/G7z5suBu7psF9V6AAIw=";
+  };
+
+  deleteVendor = true;
+
+  passthru.tests = {
+    inherit (nixosTests) birdwatcher;
+  };
+
+  meta = {
+    homepage = "https://github.com/alice-lg/birdwatcher";
+    description = "Small HTTP server meant to provide an API defined by Barry O'Donovan's birds-eye to the BIRD internet routing daemon";
+    changelog = "https://github.com/alice-lg/birdwatcher/blob/master/CHANGELOG";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ stv0g ];
+    mainProgram = "birdwatcher";
+  };
+}
diff --git a/pkgs/servers/birdwatcher/default.nix b/pkgs/servers/birdwatcher/default.nix
deleted file mode 100644
index 3afde5683c3a..000000000000
--- a/pkgs/servers/birdwatcher/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildGoModule,
-  nixosTests,
-}:
-
-buildGoModule rec {
-  pname = "birdwatcher";
-  version = "2.2.5";
-
-  vendorHash = "sha256-NTD2pnA/GeTn4tXtIFJ227qjRtvBFCjWYZv59Rumc74=";
-
-  src = fetchFromGitHub {
-    owner = "alice-lg";
-    repo = "birdwatcher";
-    rev = version;
-    hash = "sha256-TTU5TYWD/KSh/orDdQnNrQJ/G7z5suBu7psF9V6AAIw=";
-  };
-
-  deleteVendor = true;
-
-  passthru.tests = {
-    inherit (nixosTests) birdwatcher;
-  };
-
-  meta = {
-    homepage = "https://github.com/alice-lg/birdwatcher";
-    description = "Small HTTP server meant to provide an API defined by Barry O'Donovan's birds-eye to the BIRD internet routing daemon";
-    changelog = "https://github.com/alice-lg/birdwatcher/blob/master/CHANGELOG";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ stv0g ];
-    mainProgram = "birdwatcher";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bda58a57c3ec..243ff42aa683 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24096,8 +24096,6 @@ with pkgs;
 
   bird-lg = callPackage ../servers/bird-lg { };
 
-  birdwatcher = callPackage ../servers/birdwatcher { };
-
   bloat = callPackage ../servers/bloat { };
 
   bosun = callPackage ../servers/monitoring/bosun { };
