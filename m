From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uhd: fix for boost187
Date: Wed, 08 Jan 2025 09:56:24 +0000
Message-ID: <372087.patch.71733d190a88@nixpkgs.nixlore.dev>
In-Reply-To: <372087@nixpkgs.nixlore.dev>
References: <372087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372087/commits/71733d190a880e2d1926a622d37ffb57b3552132
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/EttusResearch/uhd/commit/adfe953d965e58b5931c1b1968899492c8087cf6
---
 pkgs/applications/radio/uhd/default.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/applications/radio/uhd/default.nix b/pkgs/applications/radio/uhd/default.nix
index c69de023e25f..6ff0c16a3106 100644
--- a/pkgs/applications/radio/uhd/default.nix
+++ b/pkgs/applications/radio/uhd/default.nix
@@ -1,6 +1,8 @@
 {
   lib,
   stdenv,
+  substitute,
+  fetchpatch,
   fetchurl,
   fetchFromGitHub,
   cmake,
@@ -179,6 +181,23 @@ stdenv.mkDerivation (finalAttrs: {
   # Build only the host software
   preConfigure = "cd host";
   patches = [
+    # fix for boost 187 remove on next update
+    (substitute {
+      src = fetchpatch {
+        name = "boost-187.patch";
+        url = "https://github.com/EttusResearch/uhd/commit/adfe953d965e58b5931c1b1968899492c8087cf6.patch";
+        hash = "sha256-qzxe6QhGoyBul7YjCiPJfeP+3dIoo1hh2sjgYmc9IiI=";
+      };
+      # The last two hunks in client.cc will fail without these substitutions
+      substitutions = [
+        "--replace-fail"
+        "[buffer, idx, func_name, p, this]"
+        "[=]"
+        "--replace-fail"
+        "[buffer, this]"
+        "[=]"
+      ];
+    })
     # Disable tests that fail in the sandbox, last checked at version 4.6.0.0
     ./no-adapter-tests.patch
   ];
