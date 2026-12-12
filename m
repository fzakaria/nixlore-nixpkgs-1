From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pulsar: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:31:52 +0000
Message-ID: <601267.patch.2705ec324e0b@nixpkgs.nixlore.dev>
In-Reply-To: <601267@nixpkgs.nixlore.dev>
References: <601267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601267/commits/2705ec324e0b0d9640dbd78ab369d9344633612a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulsar/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/pu/pulsar/package.nix b/pkgs/by-name/pu/pulsar/package.nix
index 7f6af8ce6e2c..e0a17b35648b 100644
--- a/pkgs/by-name/pu/pulsar/package.nix
+++ b/pkgs/by-name/pu/pulsar/package.nix
@@ -45,6 +45,7 @@
   copyDesktopItems,
   asar,
   python3,
+  bashNonInteractive,
 }:
 
 let
@@ -147,8 +148,12 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     gtk3
     libxkbfile
+    bashNonInteractive # Shebangs of pulsar.sh and the bundled node_modules and dugite scripts
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   dontBuild = true;
   dontConfigure = true;
 
