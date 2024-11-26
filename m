From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] discrete-scroll: rename from darwin.discrete-scroll
Date: Tue, 26 Nov 2024 23:43:41 +0000
Message-ID: <359465.patch.a2430c57d74d@nixpkgs.nixlore.dev>
In-Reply-To: <359465@nixpkgs.nixlore.dev>
References: <359465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359465/commits/a2430c57d74d15ea8fa932c40279462a25cf9054
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/discrete-scroll/package.nix   | 34 ++++++++++++++++++
 .../darwin/discrete-scroll/default.nix        | 36 -------------------
 pkgs/top-level/darwin-aliases.nix             |  4 +++
 pkgs/top-level/darwin-packages.nix            |  2 --
 4 files changed, 38 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/by-name/di/discrete-scroll/package.nix
 delete mode 100644 pkgs/os-specific/darwin/discrete-scroll/default.nix

diff --git a/pkgs/by-name/di/discrete-scroll/package.nix b/pkgs/by-name/di/discrete-scroll/package.nix
new file mode 100644
index 000000000000..abcde8ad9cb6
--- /dev/null
+++ b/pkgs/by-name/di/discrete-scroll/package.nix
@@ -0,0 +1,34 @@
+{ stdenv, lib, fetchFromGitHub }:
+
+## after launching for the first time, grant access for parent application (e.g. Terminal.app)
+## from 'system preferences >> security & privacy >> accessibility'
+## and then launch again
+
+stdenv.mkDerivation rec {
+  pname = "discrete-scroll";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "emreyolcu";
+    repo = "discrete-scroll";
+    rev = "v${version}";
+    sha256 = "0aqkp4kkwjlkll91xbqwf8asjww8ylsdgqvdk8d06bwdvg2cgvhg";
+  };
+
+  buildPhase = ''
+    cc -std=c99 -O3 -Wall -framework Cocoa -o dc DiscreteScroll/main.m
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp ./dc $out/bin/discretescroll
+  '';
+
+  meta = with lib; {
+    description = "Fix for OS X's scroll wheel problem";
+    homepage = "https://github.com/emreyolcu/discrete-scroll";
+    platforms = platforms.darwin;
+    license = licenses.mit;
+    maintainers = with lib.maintainers; [ bb2020 ];
+  };
+}
diff --git a/pkgs/os-specific/darwin/discrete-scroll/default.nix b/pkgs/os-specific/darwin/discrete-scroll/default.nix
deleted file mode 100644
index f38bf8d81322..000000000000
--- a/pkgs/os-specific/darwin/discrete-scroll/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ stdenv, lib, fetchFromGitHub, Cocoa }:
-
-## after launching for the first time, grant access for parent application (e.g. Terminal.app)
-## from 'system preferences >> security & privacy >> accessibility'
-## and then launch again
-
-stdenv.mkDerivation rec {
-  pname = "discrete-scroll";
-  version = "0.1.1";
-
-  src = fetchFromGitHub {
-    owner = "emreyolcu";
-    repo = "discrete-scroll";
-    rev = "v${version}";
-    sha256 = "0aqkp4kkwjlkll91xbqwf8asjww8ylsdgqvdk8d06bwdvg2cgvhg";
-  };
-
-  buildInputs = [ Cocoa ];
-
-  buildPhase = ''
-    cc -std=c99 -O3 -Wall -framework Cocoa -o dc DiscreteScroll/main.m
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp ./dc $out/bin/discretescroll
-  '';
-
-  meta = with lib; {
-    description = "Fix for OS X's scroll wheel problem";
-    homepage = "https://github.com/emreyolcu/discrete-scroll";
-    platforms = platforms.darwin;
-    license = licenses.mit;
-    maintainers = with lib.maintainers; [ bb2020 ];
-  };
-}
diff --git a/pkgs/top-level/darwin-aliases.nix b/pkgs/top-level/darwin-aliases.nix
index 6fafa5f487c4..768e908a361c 100644
--- a/pkgs/top-level/darwin-aliases.nix
+++ b/pkgs/top-level/darwin-aliases.nix
@@ -59,6 +59,10 @@ mapAliases ({
   cctools-llvm = pkgs.cctools; # added 2024-07-01
   cctools-port = pkgs.cctools; # added 2024-07-17
 
+  ### D ###
+
+  discrete-scroll = pkgs.discrete-scroll; # added 2024-11-27
+
   ### I ###
 
   insert_dylib = throw "'darwin.insert_dylib' has been renamed to 'insert-dylib'"; # added 2024-04-04
diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index ab8d9c387b40..9c9cb9043591 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -239,8 +239,6 @@ impure-cmds // apple-source-packages // apple-source-headers // stubs // {
 
   ios-deploy = callPackage ../os-specific/darwin/ios-deploy {};
 
-  discrete-scroll = callPackage ../os-specific/darwin/discrete-scroll { };
-
   # See doc/packages/darwin-builder.section.md
   linux-builder = lib.makeOverridable ({ modules }:
     let
