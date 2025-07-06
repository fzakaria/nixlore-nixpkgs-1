From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] webrtc-audio-processing: disable inline SSE on i686
Date: Sun, 06 Jul 2025 09:22:14 +0000
Message-ID: <422890.patch.26f8e78c342c@nixpkgs.nixlore.dev>
In-Reply-To: <422890@nixpkgs.nixlore.dev>
References: <422890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422890/commits/26f8e78c342cd1af989a32a0bd33f377687eb6bc
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't require SSE support so things break.
---
 pkgs/by-name/we/webrtc-audio-processing/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/we/webrtc-audio-processing/package.nix b/pkgs/by-name/we/webrtc-audio-processing/package.nix
index eaa6cced2410..03f309134a6d 100644
--- a/pkgs/by-name/we/webrtc-audio-processing/package.nix
+++ b/pkgs/by-name/we/webrtc-audio-processing/package.nix
@@ -45,7 +45,9 @@ stdenv.mkDerivation (finalAttrs: {
     abseil-cpp
   ];
 
-  mesonFlags = lib.lists.optional (!stdenv.hostPlatform.isAarch64) "-Dneon=disabled";
+  mesonFlags =
+    lib.lists.optional (!stdenv.hostPlatform.isAarch64) "-Dneon=disabled"
+    ++ lib.lists.optional (stdenv.hostPlatform.isi686) "-Dinline-sse=false";
 
   passthru.tests.pkg-config = testers.hasPkgConfigModules {
     package = finalAttrs.finalPackage;
