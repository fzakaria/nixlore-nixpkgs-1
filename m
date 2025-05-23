From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spdlog: 1.15.2 -> 1.15.3
Date: Fri, 23 May 2025 05:23:18 +0000
Message-ID: <410046.patch.9ed1a11a60cb@nixpkgs.nixlore.dev>
In-Reply-To: <410046@nixpkgs.nixlore.dev>
References: <410046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410046/commits/9ed1a11a60cb67b257a8755fc2aff9cbdc910238
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/gabime/spdlog/releases/tag/v1.15.3
---
 pkgs/by-name/sp/spdlog/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sp/spdlog/package.nix b/pkgs/by-name/sp/spdlog/package.nix
index 37e08a8dc5a2..f17dbbc07862 100644
--- a/pkgs/by-name/sp/spdlog/package.nix
+++ b/pkgs/by-name/sp/spdlog/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  fmt,
+  fmt_11,
   catch2_3,
   staticBuild ? stdenv.hostPlatform.isStatic,
 
@@ -15,19 +15,19 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "spdlog";
-  version = "1.15.2";
+  version = "1.15.3";
 
   src = fetchFromGitHub {
     owner = "gabime";
     repo = "spdlog";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9RhB4GdFjZbCIfMOWWriLAUf9DE/i/+FTXczr0pD0Vg=";
+    hash = "sha256-0rOR9G2Y4Z4OBZtUHxID0s1aXN9ejodHrurlVCA0pIo=";
   };
 
   nativeBuildInputs = [ cmake ];
   # Required to build tests, even if they aren't executed
   buildInputs = [ catch2_3 ];
-  propagatedBuildInputs = [ fmt ];
+  propagatedBuildInputs = [ fmt_11 ];
 
   cmakeFlags = [
     (lib.cmakeBool "SPDLOG_BUILD_SHARED" (!staticBuild))
