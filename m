From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] flexcpp: test bisoncpp
Date: Mon, 07 Oct 2024 15:16:53 +0000
Message-ID: <347109.patch.3e6397a81631@nixpkgs.nixlore.dev>
In-Reply-To: <347109@nixpkgs.nixlore.dev>
References: <347109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347109/commits/3e6397a81631c972ceedc87b10cbd3a6af44a0ec
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a reverse dependency.
---
 pkgs/by-name/fl/flexcpp/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/fl/flexcpp/package.nix b/pkgs/by-name/fl/flexcpp/package.nix
index 1e21e751f7d9..119d58664cd5 100644
--- a/pkgs/by-name/fl/flexcpp/package.nix
+++ b/pkgs/by-name/fl/flexcpp/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  bisoncpp,
   bobcat,
   fetchFromGitLab,
   icmake,
@@ -55,6 +56,12 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru = {
+    tests = {
+      inherit bisoncpp; # reverse dependency
+    };
+  };
+
   meta = {
     homepage = "https://fbb-git.gitlab.io/flexcpp/";
     description = "Tool for generating lexical scanners in C++";
