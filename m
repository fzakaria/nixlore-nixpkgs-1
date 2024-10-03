From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmoji: 0.5.1 -> 0.8
Date: Thu, 03 Oct 2024 08:39:17 +0000
Message-ID: <346116.patch.e0b8468c5b17@nixpkgs.nixlore.dev>
In-Reply-To: <346116@nixpkgs.nixlore.dev>
References: <346116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346116/commits/e0b8468c5b175beaaad6ad670a1118edb206422a
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Zirias/xmoji/releases/tag/v0.8
Diff: https://github.com/Zirias/xmoji/compare/refs/tags/v0.5.1...v0.8
---
 pkgs/by-name/xm/xmoji/package.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/xm/xmoji/package.nix b/pkgs/by-name/xm/xmoji/package.nix
index de0b48feaf04..b19a711ae7eb 100644
--- a/pkgs/by-name/xm/xmoji/package.nix
+++ b/pkgs/by-name/xm/xmoji/package.nix
@@ -15,18 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   name = "xmoji";
-  version = "0.5.1";
+  version = "0.8";
 
   src = fetchFromGitHub {
     owner = "Zirias";
     repo = "xmoji";
-    rev =
-      let
-        inherit (lib.versions) majorMinor patch;
-        inherit (finalAttrs) version;
-      in
-      "refs/tags/v${majorMinor version}-${patch version}";
-    hash = "sha256-ZZ1jW97JUv003bAMZZfGWbAAPgeZlpBKREaedFi3R8M=";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-uYynbzexj1MDHcU8tryJLCGmqTfYOmY0vXrHZ3MlZa0=";
     fetchSubmodules = true;
   };
 
