From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libproxy: mark unsupported on static
Date: Sun, 09 Feb 2025 10:23:40 +0000
Message-ID: <380590.patch.ca6fbe1722db@nixpkgs.nixlore.dev>
In-Reply-To: <380590@nixpkgs.nixlore.dev>
References: <380590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380590/commits/ca6fbe1722dbd223a1bb7e69601b262d58743d6d
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libproxy/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/libproxy/default.nix b/pkgs/development/libraries/libproxy/default.nix
index bb9d490b6fc7..fe65c9d3bc1e 100644
--- a/pkgs/development/libraries/libproxy/default.nix
+++ b/pkgs/development/libraries/libproxy/default.nix
@@ -135,6 +135,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://libproxy.github.io/libproxy/";
     license = licenses.lgpl21Plus;
     platforms = platforms.linux ++ platforms.darwin;
+    badPlatforms = [
+      # Mandatory libpxbackend-1.0 shared library.
+      lib.systems.inspect.platformPatterns.isStatic
+    ];
     mainProgram = "proxy";
   };
 })
