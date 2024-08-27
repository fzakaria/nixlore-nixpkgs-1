From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] proot: swig -> swig4
Date: Tue, 27 Aug 2024 01:12:22 +0000
Message-ID: <337609.patch.2faa8bb6e508@nixpkgs.nixlore.dev>
In-Reply-To: <337609@nixpkgs.nixlore.dev>
References: <337609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337609/commits/2faa8bb6e508d406f44980ebb15a7bf9b2296b42
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/proot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/proot/default.nix b/pkgs/tools/system/proot/default.nix
index adcbb1de9d2a..e9447c1e33bb 100644
--- a/pkgs/tools/system/proot/default.nix
+++ b/pkgs/tools/system/proot/default.nix
@@ -2,7 +2,7 @@
 , talloc
 , pkg-config
 , ncurses
-, docutils, swig, python3, coreutils, enablePython ? true }:
+, docutils, swig4, python3, coreutils, enablePython ? true }:
 
 stdenv.mkDerivation rec {
   pname = "proot";
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
   '';
 
   buildInputs = [ ncurses talloc ] ++ lib.optional enablePython python3;
-  nativeBuildInputs = [ pkg-config docutils ] ++ lib.optional enablePython swig;
+  nativeBuildInputs = [ pkg-config docutils ] ++ lib.optional enablePython swig4;
 
   enableParallelBuilding = true;
 
