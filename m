From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] ciscoPacketTracer8: allow overriding src
Date: Fri, 15 Nov 2024 21:59:40 +0000
Message-ID: <356289.patch.a67194f905f0@nixpkgs.nixlore.dev>
In-Reply-To: <356289@nixpkgs.nixlore.dev>
References: <356289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356289/commits/a67194f905f0b41d072e0485a2574feb44df5ba9
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/ciscoPacketTracer8/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ci/ciscoPacketTracer8/package.nix b/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
index f21558d9de36..4f0801c984b5 100644
--- a/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
+++ b/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
@@ -25,6 +25,7 @@
   copyDesktopItems,
   makeDesktopItem,
   version ? "8.2.2",
+  packetTracerSource ? null,
 }:
 
 let
@@ -43,11 +44,15 @@ let
     name = "ciscoPacketTracer8-unwrapped";
     inherit version;
 
-    src = requireFile {
-      name = names.${version};
-      hash = hashes.${version};
-      url = "https://www.netacad.com";
-    };
+    src =
+      if (packetTracerSource != null) then
+        packetTracerSource
+      else
+        requireFile {
+          name = names.${version};
+          hash = hashes.${version};
+          url = "https://www.netacad.com";
+        };
 
     buildInputs =
       [
