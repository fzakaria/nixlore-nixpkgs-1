From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/40] darwin."10.13.6".xnu: Drop unnecessary -f from rm
Date: Fri, 08 Dec 2023 22:33:41 +0000
Message-ID: <273017.patch.f430e3b02bf6@nixpkgs.nixlore.dev>
In-Reply-To: <273017@nixpkgs.nixlore.dev>
References: <273017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273017/commits/f430e3b02bf65c118b9f8c444a70c3e92a3de0ed
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix b/pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix
index f0601555775c..c9b38fe8d2fd 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix
@@ -129,7 +129,7 @@ appleDerivation' (if headersOnly then stdenvNoCC else stdenv) (
     mv $out/internal_hdr/include/mach/*.h $out/include/mach
 
     # Get rid of some junk lying around
-    rm -rf $out/internal_hdr $out/usr $out/local
+    rm -r $out/internal_hdr $out/usr $out/local
 
     # Add some symlinks
     ln -s $out/Library/Frameworks/System.framework/Versions/B \
