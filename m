From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] apt: dpkg is expected to be available in the same folder
Date: Sun, 26 Nov 2023 10:24:07 +0000
Message-ID: <270095.patch.6cd01d11d7c1@nixpkgs.nixlore.dev>
In-Reply-To: <270095@nixpkgs.nixlore.dev>
References: <270095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270095/commits/6cd01d11d7c1d6db415b45fba02b548a7670ee43
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apt/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ap/apt/package.nix b/pkgs/by-name/ap/apt/package.nix
index ad851e80d628..c006fe9586f0 100644
--- a/pkgs/by-name/ap/apt/package.nix
+++ b/pkgs/by-name/ap/apt/package.nix
@@ -77,6 +77,14 @@ stdenv.mkDerivation (finalAttrs: {
     gettext
   ];
 
+  postInstall = ''
+    # apt assumes dpkg is installed under the same $BIN_DIR folder on a Debian
+    # system (among a few other things), otherwise it will refuse to run with
+    # the following error:
+    # E: Unable to determine a suitable packaging system type
+    ln -s ${lib.getBin dpkg}/bin/dpkg $out/bin/dpkg
+  '';
+
   patches = [
     # We must specify the config and state dir outside of Nix store to be
     # writable by apt. However, this has the side effect of CMake trying to create
