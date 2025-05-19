From: "JuliusFreudenberger" <julius+git@jfreudenberger.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] teleport: remove with lib
Date: Mon, 19 May 2025 02:40:54 +0000
Message-ID: <408582.patch.e302c1fb1882@nixpkgs.nixlore.dev>
In-Reply-To: <408582@nixpkgs.nixlore.dev>
References: <408582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408582/commits/e302c1fb1882f03bac8ea0f4450293470b026f98
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f45bf7d6a61b54df4980467a3812aa736c7c1137)
---
 pkgs/servers/teleport/generic.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/teleport/generic.nix b/pkgs/servers/teleport/generic.nix
index 1bcc13f519d3..e47a9472f763 100644
--- a/pkgs/servers/teleport/generic.nix
+++ b/pkgs/servers/teleport/generic.nix
@@ -190,11 +190,11 @@ buildGoModule (finalAttrs: {
 
   passthru.tests = nixosTests.teleport;
 
-  meta = with lib; {
+  meta = {
     description = "Certificate authority and access plane for SSH, Kubernetes, web applications, and databases";
     homepage = "https://goteleport.com/";
-    license = licenses.agpl3Plus;
-    maintainers = with maintainers; [
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [
       arianvp
       justinas
       sigma
@@ -203,7 +203,7 @@ buildGoModule (finalAttrs: {
       techknowlogick
       juliusfreudenberger
     ];
-    platforms = platforms.unix;
+    platforms = lib.platforms.unix;
     # go-libfido2 is broken on platforms with less than 64-bit because it defines an array
     # which occupies more than 31 bits of address space.
     broken = stdenv.hostPlatform.parsed.cpu.bits < 64;
