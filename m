From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] focuswriter: fix build
Date: Mon, 14 Apr 2025 08:30:28 +0000
Message-ID: <398516.patch.c0c7ad47a73d@nixpkgs.nixlore.dev>
In-Reply-To: <398516@nixpkgs.nixlore.dev>
References: <398516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398516/commits/c0c7ad47a73d6539c7198140b978c034fb0ed311
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/focuswriter/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/applications/editors/focuswriter/default.nix b/pkgs/applications/editors/focuswriter/default.nix
index b4b83ff3a587..4c2e7c090428 100644
--- a/pkgs/applications/editors/focuswriter/default.nix
+++ b/pkgs/applications/editors/focuswriter/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   pkg-config,
   cmake,
   hunspell,
@@ -24,6 +25,15 @@ stdenv.mkDerivation rec {
     hash = "sha256-oivhrDF3HikbEtS1cOlHwmQYNYf3IkX+gQGW0V55IWU=";
   };
 
+  patches = [
+    # Fix build, remove at next version bump
+    # https://github.com/gottcode/focuswriter/pull/208
+    (fetchpatch {
+      url = "https://github.com/gottcode/focuswriter/commit/dd74ed4559a141653a06e7984c1251b992925775.diff";
+      hash = "sha256-1bxa91xnkF1MIQlA8JgwPHW/A80ThbVVdVtusmzd22I=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
     cmake
