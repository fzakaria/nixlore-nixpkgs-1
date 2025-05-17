From: "Thomas Watson" <twatson52@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.moderngl: fix context detection under NixOS
Date: Sat, 17 May 2025 21:36:28 +0000
Message-ID: <408155.patch.1c82291cdde1@nixpkgs.nixlore.dev>
In-Reply-To: <408155@nixpkgs.nixlore.dev>
References: <408155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408155/commits/1c82291cdde13bdf7029b7c00b86fd706252e249
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In certain situations moderngl will also try to directly load
`libGL.so`/`libEGL.so`, and fail to do so. Substitute a direct path like
in glcontext.

(cherry picked from commit f96b36ba52774d615592dfef93654156d7b40b77)
---
 pkgs/development/python-modules/moderngl/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/moderngl/default.nix b/pkgs/development/python-modules/moderngl/default.nix
index 903cfdfeef37..8852d313ec82 100644
--- a/pkgs/development/python-modules/moderngl/default.nix
+++ b/pkgs/development/python-modules/moderngl/default.nix
@@ -21,6 +21,12 @@ buildPythonPackage rec {
     hash = "sha256-UpNqmMyy8uHW48sYUospGfaDHn4/kk54i1hzutzlEps=";
   };
 
+  postPatch = ''
+    substituteInPlace _moderngl.py \
+      --replace-fail '"libGL.so"' '"${libGL}/lib/libGL.so"' \
+      --replace-fail '"libEGL.so"' '"${libGL}/lib/libEGL.so"'
+  '';
+
   build-system = [ setuptools ];
 
   buildInputs = [
