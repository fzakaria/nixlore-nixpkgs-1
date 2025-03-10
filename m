From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] gklib: use gkrand
Date: Mon, 10 Mar 2025 14:29:28 +0000
Message-ID: <388704.patch.18cc08e0ef7d@nixpkgs.nixlore.dev>
In-Reply-To: <388704@nixpkgs.nixlore.dev>
References: <388704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388704/commits/18cc08e0ef7dbb81ec91c8dbe654542ea2845475
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gk/gklib/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gk/gklib/package.nix b/pkgs/by-name/gk/gklib/package.nix
index 493de771cb2a..32bd1c132a64 100644
--- a/pkgs/by-name/gk/gklib/package.nix
+++ b/pkgs/by-name/gk/gklib/package.nix
@@ -25,6 +25,9 @@ stdenv.mkDerivation {
 
   cmakeFlags = [
     (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+    (lib.cmakeBool "NO_X86" (!stdenv.hostPlatform.isx86))
+    # force metis/parmetis to use a portable random number generator that will produce the same partitioning results on all systems
+    (lib.cmakeBool "GKRAND" true)
   ];
 
   meta = {
