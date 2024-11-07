From: "Brian McKenna" <brian@brianmckenna.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] cygwin: init as a target toolchain
Date: Thu, 07 Nov 2024 04:29:22 +0000
Message-ID: <354137.patch.8c9c583f7c86@nixpkgs.nixlore.dev>
In-Reply-To: <354137@nixpkgs.nixlore.dev>
References: <354137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354137/commits/8c9c583f7c8669141e01f25dbd61ffdaefc88398
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/examples.nix | 5 +++++
 lib/systems/parse.nix    | 9 ++++++++-
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 20f96f0849d1..b6c90ee11390 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -332,6 +332,11 @@ rec {
     useLLVM = true;
   };
 
+  x86_64-cygwin = {
+    config = "x86_64-pc-cygwin";
+    libc = "cygwin"; # cygwin (posix) toolchain
+  };
+
   # BSDs
 
   x86_64-freebsd = {
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index a2ee288f2c1f..88e49288d5fd 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -444,7 +444,7 @@ rec {
       else throw "Target specification with 1 components is ambiguous";
     "2" = # We only do 2-part hacks for things Nix already supports
       if elemAt l 1 == "cygwin"
-        then { cpu = elemAt l 0;                      kernel = "windows";  abi = "cygnus";   }
+        then mkSkeletonFromList [ (elemAt l 0) "pc" "cygwin" ]
       # MSVC ought to be the default ABI so this case isn't needed. But then it
       # becomes difficult to handle the gnu* variants for Aarch32 correctly for
       # minGW. So it's easier to make gnu* the default for the MinGW, but
@@ -479,6 +479,13 @@ rec {
                  then "windows"  # autotools breaks on -gnu for window
                  else elemAt l 2;
       }
+      # lots of tools expect a triplet for Cygwin, even though the vendor is just "pc"
+      else if elemAt l 2 == "cygwin"
+      then {
+        cpu = elemAt l 0;
+        kernel = "windows";
+        abi = "cygnus";
+      }
       else throw "Target specification with 3 components is ambiguous";
     "4" =    { cpu = elemAt l 0; vendor = elemAt l 1; kernel = elemAt l 2; abi = elemAt l 3; };
   }.${toString (length l)}
