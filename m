From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] famistudio: fix escaping CC for sed
Date: Sun, 26 May 2024 19:09:44 +0000
Message-ID: <314920.patch.a8f8f42817c7@nixpkgs.nixlore.dev>
In-Reply-To: <314920@nixpkgs.nixlore.dev>
References: <314920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314920/commits/a8f8f42817c7bf77f7c0a4a388e4f293835d59e6
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/famistudio/build-native-wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/famistudio/build-native-wrapper.nix b/pkgs/applications/audio/famistudio/build-native-wrapper.nix
index ddee5bf5712d..b7f87bca97f7 100644
--- a/pkgs/applications/audio/famistudio/build-native-wrapper.nix
+++ b/pkgs/applications/audio/famistudio/build-native-wrapper.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation {
       --replace-quiet 'g++' "$CXX"
 
     # Replacing gcc via sed, would break -static-libgcc otherwise
-    sed -i -e "s/^gcc/$CC/g" build.sh
+    sed -i -e "s/^gcc/''${CC//[\/\\&$'\n']/\\&}/g" build.sh
   '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
     # Darwin rebuild scripts try to make a universal2 dylib
     # - build dylib for non-hostPlatform
