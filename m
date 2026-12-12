From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] uhdm: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:08:20 +0000
Message-ID: <601300.patch.692866cdb263@nixpkgs.nixlore.dev>
In-Reply-To: <601300@nixpkgs.nixlore.dev>
References: <601300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601300/commits/692866cdb2639ecbf735ce059a925968717f017b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uh/uhdm/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/uh/uhdm/package.nix b/pkgs/by-name/uh/uhdm/package.nix
index 945bb0a9cc44..85cf46bf02da 100644
--- a/pkgs/by-name/uh/uhdm/package.nix
+++ b/pkgs/by-name/uh/uhdm/package.nix
@@ -21,14 +21,17 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = false; # we use all dependencies from nix
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     (python3.withPackages (p: with p; [ orderedmultidict ]))
-    gtest
   ];
 
   buildInputs = [
     capnproto
+    gtest
   ];
 
   cmakeFlags = [
