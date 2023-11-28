From: "aoife cassidy" <aoife@enby.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mus: change upstream src; migrate to by-name
Date: Tue, 28 Nov 2023 21:31:09 +0000
Message-ID: <270735.patch.7071bf24d415@nixpkgs.nixlore.dev>
In-Reply-To: <270735@nixpkgs.nixlore.dev>
References: <270735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270735/commits/7071bf24d415cf025c42eb6b60ff04d880905001
X-GitHub-Login: nbsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~sfr -> ~nbsp; author (me) changed usernames
---
 pkgs/applications/audio/mus/default.nix | 23 -----------------------
 pkgs/by-name/mu/mus/package.nix         | 23 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 --
 3 files changed, 23 insertions(+), 25 deletions(-)
 delete mode 100644 pkgs/applications/audio/mus/default.nix
 create mode 100644 pkgs/by-name/mu/mus/package.nix

diff --git a/pkgs/applications/audio/mus/default.nix b/pkgs/applications/audio/mus/default.nix
deleted file mode 100644
index bfd92760a1c3..000000000000
--- a/pkgs/applications/audio/mus/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ lib, fetchFromSourcehut, rustPlatform }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "mus";
-  version = "0.2.0";
-
-  src = fetchFromSourcehut {
-    owner = "~sfr";
-    repo = pname;
-    rev = version;
-    hash = "sha256-yvMV+lhU9Wtwrhw0RKRUNFNznvZP0zcnT6jqPaqzhUs=";
-  };
-
-  cargoHash = "sha256-K9B8y9pOHcAOrUCmCB0zW2wy81DTF3K97gPYmAiKwAM=";
-
-  meta = with lib; {
-    description = "a pretty good mpd client";
-    homepage = "https://sr.ht/~sfr/mus";
-    license = licenses.mit;
-    maintainers = with maintainers; [ nbsp ];
-    mainProgram = "mus";
-  };
-}
diff --git a/pkgs/by-name/mu/mus/package.nix b/pkgs/by-name/mu/mus/package.nix
new file mode 100644
index 000000000000..c1abc1666ab2
--- /dev/null
+++ b/pkgs/by-name/mu/mus/package.nix
@@ -0,0 +1,23 @@
+{ lib, fetchFromSourcehut, rustPlatform }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "mus";
+  version = "0.2.0";
+
+  src = fetchFromSourcehut {
+    owner = "~nbsp";
+    repo = pname;
+    rev = version;
+    hash = "sha256-yvMV+lhU9Wtwrhw0RKRUNFNznvZP0zcnT6jqPaqzhUs=";
+  };
+
+  cargoHash = "sha256-K9B8y9pOHcAOrUCmCB0zW2wy81DTF3K97gPYmAiKwAM=";
+
+  meta = with lib; {
+    description = "a pretty good mpd client";
+    homepage = "https://sr.ht/~nbsp/mus";
+    license = licenses.mit;
+    maintainers = with maintainers; [ nbsp ];
+    mainProgram = "mus";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3193ba6e52b8..5da23acd9534 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -40568,8 +40568,6 @@ with pkgs;
 
   morph = callPackage ../tools/package-management/morph { };
 
-  mus = callPackage ../applications/audio/mus { };
-
   muse = libsForQt5.callPackage ../applications/audio/muse { };
 
   museeks = callPackage ../applications/audio/museeks { };
