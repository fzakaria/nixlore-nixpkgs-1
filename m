From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] openalSoft: 1.23.1 -> 1.24.2; add nix-update-script
Date: Thu, 20 Mar 2025 20:36:26 +0000
Message-ID: <391655.patch.383ed07604fa@nixpkgs.nixlore.dev>
In-Reply-To: <391655@nixpkgs.nixlore.dev>
References: <391655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391655/commits/383ed07604faa3f26da88aacb36f87b814ef2235
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openal-soft/default.nix | 14 +++++++++++---
 .../libraries/openal-soft/search-out.patch         | 10 +++++-----
 2 files changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/openal-soft/default.nix b/pkgs/development/libraries/openal-soft/default.nix
index 9972d316a941..c26a20d66b88 100644
--- a/pkgs/development/libraries/openal-soft/default.nix
+++ b/pkgs/development/libraries/openal-soft/default.nix
@@ -16,17 +16,18 @@
   CoreServices,
   AudioUnit,
   AudioToolbox,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
   pname = "openal-soft";
-  version = "1.23.1";
+  version = "1.24.2";
 
   src = fetchFromGitHub {
     owner = "kcat";
     repo = "openal-soft";
-    rev = version;
-    sha256 = "sha256-jwY1NzNJdWIvVv7TvJyg4cIGFLWGZhL3BkMI1NbOEG0=";
+    tag = version;
+    sha256 = "sha256-ECrIkxMACPsWehtJWwTmoYj6hGcsdxwVuTiQywG36Y8=";
   };
 
   patches = [
@@ -73,6 +74,13 @@ stdenv.mkDerivation rec {
     remove-references-to -t ${pipewire.dev} $(readlink -f $out/lib/*.so)
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^(\\d+\\.\\d+\\.\\d+)$"
+    ];
+  };
+
   meta = with lib; {
     description = "OpenAL alternative";
     homepage = "https://openal-soft.org/";
diff --git a/pkgs/development/libraries/openal-soft/search-out.patch b/pkgs/development/libraries/openal-soft/search-out.patch
index 5813cd48ee67..cad93490c8c7 100644
--- a/pkgs/development/libraries/openal-soft/search-out.patch
+++ b/pkgs/development/libraries/openal-soft/search-out.patch
@@ -1,11 +1,11 @@
-diff --git a/alc/helpers.cpp b/alc/helpers.cpp
-index 8c1c856..19bbc0f 100644
+diff --git a/core/helpers.cpp b/core/helpers.cpp
+index cff864c5..8c9bf602 100644
 --- a/core/helpers.cpp
 +++ b/core/helpers.cpp
-@@ -402,6 +402,7 @@ al::vector<std::string> SearchDataFiles(const char *ext, const char *subdir)
- 
-         DirectorySearch(path.c_str(), ext, &results);
+@@ -179,6 +179,7 @@ auto SearchDataFiles(const std::string_view ext, const std::string_view subdir)
+         DirectorySearch(fs::path{buffer.get()}/path, ext, &results);
      }
+ #endif
 +    DirectorySearch("@OUT@/share/", ext, &results);
  
      return results;
