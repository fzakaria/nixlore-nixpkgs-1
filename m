From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] no-broken-symlinks: check for reflexivity before dangling
Date: Fri, 03 Jan 2025 23:35:04 +0000
Message-ID: <370750.patch.9b9badd9578d@nixpkgs.nixlore.dev>
In-Reply-To: <370750@nixpkgs.nixlore.dev>
References: <370750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370750/commits/9b9badd9578d7a2306177f51c629c5be4a68dcc1
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/no-broken-symlinks.sh         | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/no-broken-symlinks.sh b/pkgs/build-support/setup-hooks/no-broken-symlinks.sh
index 8117da45d80d..142a2fca720f 100644
--- a/pkgs/build-support/setup-hooks/no-broken-symlinks.sh
+++ b/pkgs/build-support/setup-hooks/no-broken-symlinks.sh
@@ -51,22 +51,22 @@ noBrokenSymlinks() {
       fi
     fi
 
-    if [[ ! -e $symlinkTarget ]]; then
-      # symlinkTarget does not exist
-      errorMessage="the symlink $path points to a missing target $symlinkTarget"
-      if [[ -z ${allowDanglingSymlinks-} ]]; then
+    if [[ $path == "$symlinkTarget" ]]; then
+      # symlinkTarget is reflexive
+      errorMessage="the symlink $path is reflexive $symlinkTarget"
+      if [[ -z ${allowReflexiveSymlinks-} ]]; then
         nixErrorLog "$errorMessage"
-        numDanglingSymlinks+=1
+        numReflexiveSymlinks+=1
       else
         nixInfoLog "$errorMessage"
       fi
 
-    elif [[ $path == "$symlinkTarget" ]]; then
-      # symlinkTarget is exists and is reflexive
-      errorMessage="the symlink $path is reflexive $symlinkTarget"
-      if [[ -z ${allowReflexiveSymlinks-} ]]; then
+    elif [[ ! -e $symlinkTarget ]]; then
+      # symlinkTarget does not exist
+      errorMessage="the symlink $path points to a missing target $symlinkTarget"
+      if [[ -z ${allowDanglingSymlinks-} ]]; then
         nixErrorLog "$errorMessage"
-        numReflexiveSymlinks+=1
+        numDanglingSymlinks+=1
       else
         nixInfoLog "$errorMessage"
       fi
