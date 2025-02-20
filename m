From: =?utf-8?q?Miguel_Madrid-Menc=C3=ADa?= <miguel.madrid.mencia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gomi: 1.4.3 -> 1.5.0
Date: Thu, 20 Feb 2025 11:23:09 +0000
Message-ID: <383627.patch.f3f5631ab24d@nixpkgs.nixlore.dev>
In-Reply-To: <383627@nixpkgs.nixlore.dev>
References: <383627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383627/commits/f3f5631ab24da8482dbd1fbf4392a0c991f32b1e
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nikolay Korotkiy <sikmir@disroot.org>
---
 pkgs/by-name/go/gomi/package.nix | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/go/gomi/package.nix b/pkgs/by-name/go/gomi/package.nix
index c54911b62e9f..fd4697a678c9 100644
--- a/pkgs/by-name/go/gomi/package.nix
+++ b/pkgs/by-name/go/gomi/package.nix
@@ -6,24 +6,27 @@
 
 buildGoModule rec {
   pname = "gomi";
-  version = "1.3.2";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "b4b4r07";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-mLsAT3V6rY7MGs7bq5YctSAEadQ3Ocgm/rdT1Zn6Vo0=";
+    repo = "gomi";
+    tag = "v${version}";
+    hash = "sha256-vUHMVyaUvMNCLUxPkR+Bk+As2A1W6ePyyuPv3SmM48Y=";
   };
 
-  vendorHash = "sha256-GHxBoY09od1qrfSVSjWjSC0fDT2HQkmg5ig4iCFH/bo=";
+  vendorHash = "sha256-znyk+ffDUo1nOWeM5k/WE2EE9FVvLxXyM/dV8KUSioU=";
 
   subPackages = [ "." ];
 
-  meta = with lib; {
+  meta = {
     description = "Replacement for UNIX rm command";
     homepage = "https://github.com/b4b4r07/gomi";
-    license = licenses.mit;
-    maintainers = with maintainers; [ ozkutuk ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      mimame
+      ozkutuk
+    ];
     mainProgram = "gomi";
   };
 }
