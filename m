From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] txtpbfmt: move to by-name
Date: Thu, 01 Aug 2024 11:07:13 +0000
Message-ID: <331505.patch.273ed6d57aad@nixpkgs.nixlore.dev>
In-Reply-To: <331505@nixpkgs.nixlore.dev>
References: <331505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331505/commits/273ed6d57aad64c382b1edaab76ad78561bb3129
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tx/txtpbfmt/package.nix        | 25 +++++++++++++++++++++
 pkgs/development/tools/txtpbfmt/default.nix | 25 ---------------------
 pkgs/top-level/all-packages.nix             |  2 --
 3 files changed, 25 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/by-name/tx/txtpbfmt/package.nix
 delete mode 100644 pkgs/development/tools/txtpbfmt/default.nix

diff --git a/pkgs/by-name/tx/txtpbfmt/package.nix b/pkgs/by-name/tx/txtpbfmt/package.nix
new file mode 100644
index 000000000000..d08fe67330a2
--- /dev/null
+++ b/pkgs/by-name/tx/txtpbfmt/package.nix
@@ -0,0 +1,25 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule {
+  pname = "txtpbfmt";
+  version = "0-unstable-2024-04-16";
+
+  src = fetchFromGitHub {
+    owner = "protocolbuffers";
+    repo = "txtpbfmt";
+    rev = "1e18ef0a7fdc4d28b9223d2d50b4b2be7024519e";
+    hash = "sha256-L96aEAlPvdBXxAbH8IszQK0r7ouICmFrkHtTJe/dD+E=";
+  };
+
+  vendorHash = "sha256-IdD+R8plU4/e9fQaGSM5hJxyMECb6hED0Qg8afwHKbY=";
+
+  ldflags = [ "-s" "-w" ];
+
+  meta = with lib; {
+    description = "Formatter for text proto files";
+    homepage = "https://github.com/protocolbuffers/txtpbfmt";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ aaronjheng ];
+    mainProgram = "txtpbfmt";
+  };
+}
diff --git a/pkgs/development/tools/txtpbfmt/default.nix b/pkgs/development/tools/txtpbfmt/default.nix
deleted file mode 100644
index d08fe67330a2..000000000000
--- a/pkgs/development/tools/txtpbfmt/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-buildGoModule {
-  pname = "txtpbfmt";
-  version = "0-unstable-2024-04-16";
-
-  src = fetchFromGitHub {
-    owner = "protocolbuffers";
-    repo = "txtpbfmt";
-    rev = "1e18ef0a7fdc4d28b9223d2d50b4b2be7024519e";
-    hash = "sha256-L96aEAlPvdBXxAbH8IszQK0r7ouICmFrkHtTJe/dD+E=";
-  };
-
-  vendorHash = "sha256-IdD+R8plU4/e9fQaGSM5hJxyMECb6hED0Qg8afwHKbY=";
-
-  ldflags = [ "-s" "-w" ];
-
-  meta = with lib; {
-    description = "Formatter for text proto files";
-    homepage = "https://github.com/protocolbuffers/txtpbfmt";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ aaronjheng ];
-    mainProgram = "txtpbfmt";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bff116702190..4ab34abe7e58 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13600,8 +13600,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  txtpbfmt = callPackage ../development/tools/txtpbfmt { };
-
   ipbt = callPackage ../tools/misc/ipbt { };
 
   tuckr = callPackage ../applications/misc/tuckr { };
