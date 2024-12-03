From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ci/eval: evaluate pkgsStatic in Github Actions
Date: Tue, 03 Dec 2024 19:13:00 +0000
Message-ID: <361529.patch.5f87446c66c7@nixpkgs.nixlore.dev>
In-Reply-To: <361529@nixpkgs.nixlore.dev>
References: <361529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361529/commits/5f87446c66c7e3a6d37a305bd64dcd18854f3b7c
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/supportedSystems.nix        | 9 +++++++--
 pkgs/top-level/release-lib.nix | 2 ++
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/ci/supportedSystems.nix b/ci/supportedSystems.nix
index 471f84b92fc2..c97832a94feb 100644
--- a/ci/supportedSystems.nix
+++ b/ci/supportedSystems.nix
@@ -1,6 +1,11 @@
 [
-  "aarch64-linux"
   "aarch64-darwin"
-  "x86_64-linux"
+  "aarch64-linux"
   "x86_64-darwin"
+  "x86_64-linux"
+
+  # The only thing "supported" here is preventing eval failures
+  # "x86_64-cygwin"
+  # "x86_64-freebsd"
+  "x86_64-musl"
 ]
diff --git a/pkgs/top-level/release-lib.nix b/pkgs/top-level/release-lib.nix
index c7581c47d341..5bbaaf68bfc3 100644
--- a/pkgs/top-level/release-lib.nix
+++ b/pkgs/top-level/release-lib.nix
@@ -57,6 +57,7 @@ let
     pkgs_i686_freebsd = packageSet' { system = "i686-freebsd"; };
     pkgs_i686_cygwin = packageSet' { system = "i686-cygwin"; };
     pkgs_x86_64_cygwin = packageSet' { system = "x86_64-cygwin"; };
+    pkgs_x86_64_musl = packageSet' { config = "x86_64-unknown-linux-musl"; isStatic = true; };
 
     in system:
       if system == "x86_64-linux" then pkgs_x86_64_linux
@@ -71,6 +72,7 @@ let
       else if system == "i686-freebsd" then pkgs_i686_freebsd
       else if system == "i686-cygwin" then pkgs_i686_cygwin
       else if system == "x86_64-cygwin" then pkgs_x86_64_cygwin
+      else if system == "x86_64-musl" then pkgs_x86_64_musl
       else abort "unsupported system type: ${system}";
 
   pkgsFor = pkgsForCross null;
