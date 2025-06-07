From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] plutosvg: patch includedir path
Date: Sat, 07 Jun 2025 14:52:24 +0000
Message-ID: <414762.patch.ea354d7bfa75@nixpkgs.nixlore.dev>
In-Reply-To: <414762@nixpkgs.nixlore.dev>
References: <414762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414762/commits/ea354d7bfa759706843bc08f8d7d8c6d3b3f5544
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/pl/plutosvg/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/pl/plutosvg/package.nix b/pkgs/by-name/pl/plutosvg/package.nix
index acc3a99b837f..c702483f2927 100644
--- a/pkgs/by-name/pl/plutosvg/package.nix
+++ b/pkgs/by-name/pl/plutosvg/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   nix-update-script,
   validatePkgConfig,
   testers,
@@ -28,6 +29,11 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # https://github.com/sammycage/plutosvg/pull/29
     ./0001-Emit-correct-pkg-config-file-if-paths-are-absolute.patch
+    # https://github.com/sammycage/plutosvg/pull/31
+    (fetchpatch {
+      url = "https://github.com/sammycage/plutosvg/commit/17d60020e0b24299fae0e7df37637448b3b51488.patch";
+      hash = "sha256-hY25ttsLQwvtQmDeOGSoCVDy34GUA0tNai/L3wpmPUo=";
+    })
   ];
 
   nativeBuildInputs = [
