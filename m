From: "Adam J. Butler" <85082674+adam248@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] decent-sampler: init at 1.9.4
Date: Sat, 09 Dec 2023 03:34:39 +0000
Message-ID: <273058.patch.3e7712c20a7f@nixpkgs.nixlore.dev>
In-Reply-To: <273058@nixpkgs.nixlore.dev>
References: <273058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273058/commits/3e7712c20a7f2becadb6f829ea195ff211dd36d4
X-GitHub-Login: adam248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/decent-sampler/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ds/decent-sampler/package.nix b/pkgs/by-name/ds/decent-sampler/package.nix
index 15f3e949c88a..5b0087bd173a 100644
--- a/pkgs/by-name/ds/decent-sampler/package.nix
+++ b/pkgs/by-name/ds/decent-sampler/package.nix
@@ -9,11 +9,11 @@
 , }:
 
 let
-  name = "decent-sampler";
+  pname = "decent-sampler-unwrapped";
   version = "1.9.4";
 
   decent-sampler = stdenv.mkDerivation {
-    inherit name version;
+    inherit pname version;
 
     src = fetchzip {
       # dropbox link: https://www.dropbox.com/sh/dwyry6xpy5uut07/AABBJ84bjTTSQWzXGG5TOQpfa\
@@ -31,7 +31,7 @@ let
 in
 
 buildFHSEnv {
-  inherit name version;
+  name = "decent-sampler";
 
   targetPkgs = pkgs: [
     decent-sampler
