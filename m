From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] makemkv: 1.17.7 -> 1.17.8
Date: Thu, 03 Oct 2024 18:37:49 +0000
Message-ID: <346220.patch.98e703bdef01@nixpkgs.nixlore.dev>
In-Reply-To: <346220@nixpkgs.nixlore.dev>
References: <346220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346220/commits/98e703bdef010382fc4b8c5f68566e2ae5d50847
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/makemkv/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/video/makemkv/default.nix b/pkgs/applications/video/makemkv/default.nix
index 69e90d8c94e2..81a1160af205 100644
--- a/pkgs/applications/video/makemkv/default.nix
+++ b/pkgs/applications/video/makemkv/default.nix
@@ -18,21 +18,21 @@
 }:
 
 let
-  version = "1.17.7";
+  version = "1.17.8";
   # Using two URLs as the first one will break as soon as a new version is released
   src_bin = fetchurl {
     urls = [
       "http://www.makemkv.com/download/makemkv-bin-${version}.tar.gz"
       "http://www.makemkv.com/download/old/makemkv-bin-${version}.tar.gz"
     ];
-    hash = "sha256-jFvIMbyVKx+HPMhFDGTjktsLJHm2JtGA8P/JZWaJUdA=";
+    hash = "sha256-jg9UdDDZr+7ZdseJtb7N+y7Prhyq3hLo4+EZpzRxcEE=";
   };
   src_oss = fetchurl {
     urls = [
       "http://www.makemkv.com/download/makemkv-oss-${version}.tar.gz"
       "http://www.makemkv.com/download/old/makemkv-oss-${version}.tar.gz"
     ];
-    hash = "sha256-di5VLUb57HWnxi3LfZfA/Z5qFRINDvb1oIDO4pHToO8=";
+    hash = "sha256-knUrzj/J+Xk5N1tg0q9iIXT+hqStkkjL3Yc2Yp5tvIo=";
   };
 in
 mkDerivation {
@@ -105,7 +105,7 @@ mkDerivation {
         }
         oldVersion=${lib.escapeShellArg version}
         newVersion=$(get_version)
-        if [[ $oldVersion == $newVersion ]]; then
+        if [[ $oldVersion == "$newVersion" ]]; then
           echo "$0: New version same as old version, nothing to do." >&2
           exit
         fi
