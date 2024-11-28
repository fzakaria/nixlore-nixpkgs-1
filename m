From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mihomo-party: 1.4.5 -> 1.5.12
Date: Thu, 28 Nov 2024 18:15:01 +0000
Message-ID: <359912.patch.d35845f8f8ba@nixpkgs.nixlore.dev>
In-Reply-To: <359912@nixpkgs.nixlore.dev>
References: <359912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359912/commits/d35845f8f8ba8abaebe1011e8dbe882126606958
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mihomo-party/package.nix | 36 ++++++++++++++++++------
 1 file changed, 27 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/mi/mihomo-party/package.nix b/pkgs/by-name/mi/mihomo-party/package.nix
index 1a879e408e93..8c46298a4005 100644
--- a/pkgs/by-name/mi/mihomo-party/package.nix
+++ b/pkgs/by-name/mi/mihomo-party/package.nix
@@ -15,15 +15,31 @@
   libGL,
 }:
 let
-  pname = "mihomo-party";
-  version = "1.4.5";
-  src = fetchurl {
-    url = "https://github.com/mihomo-party-org/mihomo-party/releases/download/v${version}/mihomo-party-linux-${version}-amd64.deb";
-    hash = "sha256-O332nt2kgpDGY84S78Tx2PGUw1Pyj80ab2ZE3woYm4Y=";
-  };
+  version = "1.5.12";
+  src =
+    let
+      inherit (stdenv.hostPlatform) system;
+      selectSystem = attrs: attrs.${system};
+      suffix = selectSystem {
+        x86_64-linux = "amd64";
+        aarch64-linux = "arm64";
+      };
+      hash = selectSystem {
+        x86_64-linux = "sha256-1vJ2FcJOcpNyfSm5HyLkexsULBBPlI0AW2jXuhK8khA=";
+        aarch64-linux = "sha256-P+zCO6HxcQJAGIVxOSRga+1Bqtn31mw2v+/EyEDpgF8=";
+      };
+    in
+    fetchurl {
+      url = "https://github.com/mihomo-party-org/mihomo-party/releases/download/v${version}/mihomo-party-linux-${version}-${suffix}.deb";
+      inherit hash;
+    };
 in
 stdenv.mkDerivation {
-  inherit pname version src;
+  inherit version src;
+
+  pname = "mihomo-party";
+
+  passthru.updateScript = ./update.sh;
 
   nativeBuildInputs = [
     dpkg
@@ -70,8 +86,10 @@ stdenv.mkDerivation {
     description = "Another Mihomo GUI";
     homepage = "https://github.com/mihomo-party-org/mihomo-party";
     mainProgram = "mihomo-party";
-    platforms = with lib.platforms; linux ++ darwin;
-    broken = !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64);
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
     license = lib.licenses.gpl3Plus;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with lib.maintainers; [ aucub ];
