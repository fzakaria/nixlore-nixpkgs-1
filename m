From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] fixup! nixos/redlib: use upstream systemd service file
Date: Tue, 01 Oct 2024 14:47:08 +0000
Message-ID: <345715.patch.743d0ff90b27@nixpkgs.nixlore.dev>
In-Reply-To: <345715@nixpkgs.nixlore.dev>
References: <345715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345715/commits/743d0ff90b27b632e30c1ac53ea702d98a0d15f9
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redlib/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/redlib/package.nix b/pkgs/by-name/re/redlib/package.nix
index 4eb49d21d966..594a8f2c1b04 100644
--- a/pkgs/by-name/re/redlib/package.nix
+++ b/pkgs/by-name/re/redlib/package.nix
@@ -26,8 +26,8 @@ rustPlatform.buildRustPackage rec {
 
   postInstall = ''
     install -Dm644 contrib/redlib.service $out/lib/systemd/system/redlib.service
-    sed -i "s#/usr/bin/redlib#$out/bin/redlib#" $out/lib/systemd/system/redlib.service
-    sed -i "/EnvironmentFile/d" $out/lib/systemd/system/redlib.service
+    substituteInPlace $out/lib/systemd/system/redlib.service \
+      --replace-fail "/usr/bin/redlib" "$out/bin/redlib"
   '';
 
   checkFlags = [
