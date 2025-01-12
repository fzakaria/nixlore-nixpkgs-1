From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] lm_sensors: patch unconditionally
Date: Sun, 12 Jan 2025 17:26:17 +0000
Message-ID: <373242.patch.dcd56b155a32@nixpkgs.nixlore.dev>
In-Reply-To: <373242@nixpkgs.nixlore.dev>
References: <373242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373242/commits/dcd56b155a3284151b83f4a942dd6d7584d3318b
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lm/lm_sensors/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lm/lm_sensors/package.nix b/pkgs/by-name/lm/lm_sensors/package.nix
index bf35fa9801f4..6748d60926ac 100644
--- a/pkgs/by-name/lm/lm_sensors/package.nix
+++ b/pkgs/by-name/lm/lm_sensors/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation {
     hash = "sha256-9lfHCcODlS7sZMjQhK0yQcCBEoGyZOChx/oM0CU37sY=";
   };
 
-  patches = lib.optionals sensord [
+  patches = [
     # Fix compile failure on GCC 14 with `sensord` enabled.
     # From: https://github.com/lm-sensors/lm-sensors/pull/483
     (fetchpatch {
