From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ogen: 1.4.1 -> 1.8.1
Date: Wed, 04 Dec 2024 13:49:20 +0000
Message-ID: <361761.patch.0fb055abfad6@nixpkgs.nixlore.dev>
In-Reply-To: <361761@nixpkgs.nixlore.dev>
References: <361761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361761/commits/0fb055abfad63dcb62a4b57f61364ba473314001
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ogen-go/ogen/compare/v1.4.1...v1.8.1
---
 .../og/ogen/modify-version-handling.patch     | 16 --------------
 pkgs/by-name/og/ogen/package.nix              | 22 +++++++++++++++----
 2 files changed, 18 insertions(+), 20 deletions(-)
 delete mode 100644 pkgs/by-name/og/ogen/modify-version-handling.patch

diff --git a/pkgs/by-name/og/ogen/modify-version-handling.patch b/pkgs/by-name/og/ogen/modify-version-handling.patch
deleted file mode 100644
index 892c29a24e9a..000000000000
--- a/pkgs/by-name/og/ogen/modify-version-handling.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/internal/ogenversion/ogenversion.go b/internal/ogenversion/ogenversion.go
-index 5db622d3..fe71f95e 100644
---- a/internal/ogenversion/ogenversion.go
-+++ b/internal/ogenversion/ogenversion.go
-@@ -17,9 +17,9 @@ var getOnce struct {
- 
- func getOgenVersion(m *debug.Module) (string, bool) {
- 	if m == nil || m.Path != "github.com/ogen-go/ogen" {
--		return "", false
-+		return "1.4.1", true
- 	}
--	return m.Version, true
-+	return "1.4.1", true
- }
- 
- func getInfo() (Info, bool) {
diff --git a/pkgs/by-name/og/ogen/package.nix b/pkgs/by-name/og/ogen/package.nix
index b65631cc89a8..10619e08a858 100644
--- a/pkgs/by-name/og/ogen/package.nix
+++ b/pkgs/by-name/og/ogen/package.nix
@@ -2,28 +2,42 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 buildGoModule rec {
   pname = "ogen";
-  version = "1.4.1";
+  version = "1.8.1";
 
   src = fetchFromGitHub {
     owner = "ogen-go";
     repo = "ogen";
     rev = "refs/tags/v${version}";
-    hash = "sha256-SwJY9VQafclAxEQ/cbRJALvMLlnSIItIOz92XzuCoCk=";
+    hash = "sha256-gB9K+uRtTSPPy72F15Hagl22R5VD3vD8S455UOkOctA=";
   };
 
-  vendorHash = "sha256-IxG7y0Zy0DerCh5DRdSWSaD643BG/8Wj2wuYvkn+XzE=";
+  # ogen reads version from runtime/debug buildinfo
+  # which is not overridable as of now?
+  postPatch = ''
+    substituteInPlace internal/ogenversion/ogenversion.go \
+      --replace-fail 'return m.Version, true' 'return "${version}", true'
+  '';
 
-  patches = [ ./modify-version-handling.patch ];
+  vendorHash = "sha256-Wdt5KiSIHWYZ8kak03rDFnZesYsX3UlIKwPYDRZqNBY=";
 
   subPackages = [
     "cmd/ogen"
     "cmd/jschemagen"
   ];
 
+  # default checkPhase doesn't run anything
+  # enabling test requires generating files and changing go.sum
+  doCheck = false;
+
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   meta = {
     description = "OpenAPI v3 Code Generator for Go";
     homepage = "https://github.com/ogen-go/ogen";
