From: "Benjamin Kaylor" <blkaylor22@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] init
Date: Sun, 03 Mar 2024 04:01:41 +0000
Message-ID: <292946.patch.f8dfbce87037@nixpkgs.nixlore.dev>
In-Reply-To: <292946@nixpkgs.nixlore.dev>
References: <292946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292946/commits/f8dfbce87037ebb6d8f95d0e4078ae43ef123091
X-GitHub-Login: KaylorBen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/fflogs/default.nix   | 10 ++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/games/fflogs/default.nix

diff --git a/pkgs/games/fflogs/default.nix b/pkgs/games/fflogs/default.nix
new file mode 100644
index 000000000000..1d3edbb38d37
--- /dev/null
+++ b/pkgs/games/fflogs/default.nix
@@ -0,0 +1,10 @@
+let
+  version = "8.3.4";
+in { pkgs ? import <nixpkgs> {} }:
+pkgs.appimageTools.wrapType2 {
+  name = "fflogs";
+  src = pkgs.fetchurl {
+    url = "https://github.com/RPGLogs/Uploaders-fflogs/releases/download/v${version}/fflogs-v${version}.AppImage";
+    sha256 = "uYV2uB0rjlzBJCtAknOPXHugA5JZVxToHICtZuNY/lE=";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 689a49324583..a971c8707bef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8092,6 +8092,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
+  fflogs = callPackage ../games/fflogs { };
+
   ffsend = callPackage ../tools/misc/ffsend {
     inherit (darwin.apple_sdk.frameworks) Security AppKit;
   };
