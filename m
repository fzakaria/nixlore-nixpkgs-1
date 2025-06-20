From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ryzen-smu: 0.1.5-unstable-2024-01-03 -> 0.1.5-unstable-2025-06-04
Date: Fri, 20 Jun 2025 07:48:46 +0000
Message-ID: <418359.patch.48530b3b4375@nixpkgs.nixlore.dev>
In-Reply-To: <418359@nixpkgs.nixlore.dev>
References: <418359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418359/commits/48530b3b4375a0d937dbd58e10e589e28dac5c57
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ryzen-smu/default.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/os-specific/linux/ryzen-smu/default.nix b/pkgs/os-specific/linux/ryzen-smu/default.nix
index 40226010ec9e..cdeac45c8e1d 100644
--- a/pkgs/os-specific/linux/ryzen-smu/default.nix
+++ b/pkgs/os-specific/linux/ryzen-smu/default.nix
@@ -6,17 +6,17 @@
 }:
 
 let
-  version = "0.1.5-unstable-2024-01-03";
+  version = "0.1.5-unstable-2025-06-04";
 
   ## Upstream has not been merging PRs.
   ## Nixpkgs maintainers are providing a
   ## repo with PRs merged until upstream is
   ## updated.
   src = fetchFromGitHub {
-    owner = "Cryolitia";
+    owner = "amkillam";
     repo = "ryzen_smu";
-    rev = "ce1aa918efa33ca79998f0f7d467c04d4b07016c";
-    hash = "sha256-s9SSmbL6ixWqZUKEhrZdxN4xoWgk+8ClZPoKq2FDAAE=";
+    rev = "9f9569f889935f7c7294cc32c1467e5a4081701a";
+    hash = "sha256-i8T0+kUYsFMzYO3h6ffUXP1fgGOXymC4Ml2dArQLOdk=";
   };
 
   monitor-cpu = stdenv.mkDerivation {
@@ -59,11 +59,11 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Linux kernel driver that exposes access to the SMU (System Management Unit) for certain AMD Ryzen Processors";
-    homepage = "https://gitlab.com/leogx9r/ryzen_smu";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [
+    homepage = "https://github.com/amkillam/ryzen_smu";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
       Cryolitia
       phdyellow
     ];
