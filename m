From: "Maxim Karasev" <mxkrsv@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cutter: add qtwayland to build inputs
Date: Fri, 08 Dec 2023 23:00:14 +0000
Message-ID: <273032.patch.f62f553d4419@nixpkgs.nixlore.dev>
In-Reply-To: <273032@nixpkgs.nixlore.dev>
References: <273032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273032/commits/f62f553d4419be6e0deb1361ed4d0a9d91b7a665
X-GitHub-Login: mxkrsv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #174946.
---
 pkgs/development/tools/analysis/rizin/cutter.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/analysis/rizin/cutter.nix b/pkgs/development/tools/analysis/rizin/cutter.nix
index f20f77eca7a2..480f20f04f49 100644
--- a/pkgs/development/tools/analysis/rizin/cutter.nix
+++ b/pkgs/development/tools/analysis/rizin/cutter.nix
@@ -11,6 +11,7 @@
 # Qt
 , qt5compat
 , qtbase
+, qtwayland
 , qtsvg
 , qttools
 , qtwebengine
@@ -61,6 +62,8 @@ let cutter = stdenv.mkDerivation rec {
     qttools
     qtwebengine
     rizin
+  ] ++ lib.optionals stdenv.isLinux [
+    qtwayland
   ];
 
   cmakeFlags = [
