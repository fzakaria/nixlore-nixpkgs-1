From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] spnavcfg: add X11 to the build inputs
Date: Tue, 24 Oct 2023 11:12:54 +0000
Message-ID: <263120.patch.6d3cc7422121@nixpkgs.nixlore.dev>
In-Reply-To: <263120@nixpkgs.nixlore.dev>
References: <263120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263120/commits/6d3cc7422121699491d4368c153c2928d49d9bc8
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/spnavcfg/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/misc/spnavcfg/default.nix b/pkgs/applications/misc/spnavcfg/default.nix
index 31344c388a27..7b5e3ed47ab7 100644
--- a/pkgs/applications/misc/spnavcfg/default.nix
+++ b/pkgs/applications/misc/spnavcfg/default.nix
@@ -5,6 +5,7 @@
   fetchpatch,
   pkg-config,
   libspnav,
+  libX11,
 
   # Qt6 support is close: https://github.com/FreeSpacenav/spnavcfg/issues/43
   libsForQt5,
@@ -32,9 +33,11 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     libsForQt5.wrapQtAppsHook
   ];
+
   buildInputs = [
     libsForQt5.qtbase
     libspnav
+    libX11
   ];
 
   meta = with lib; {
