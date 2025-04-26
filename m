From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gdbuspp: add `passthru.updateScript`
Date: Sat, 26 Apr 2025 14:17:23 +0000
Message-ID: <402044.patch.7b5789390887@nixpkgs.nixlore.dev>
In-Reply-To: <402044@nixpkgs.nixlore.dev>
References: <402044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402044/commits/7b5789390887a7fb0caef2c2659dff8f50fac755
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdbuspp/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gd/gdbuspp/package.nix b/pkgs/by-name/gd/gdbuspp/package.nix
index 1d371de5192f..178de797b65f 100644
--- a/pkgs/by-name/gd/gdbuspp/package.nix
+++ b/pkgs/by-name/gd/gdbuspp/package.nix
@@ -6,6 +6,7 @@
   ninja,
   glib,
   pkg-config,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -30,6 +31,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ glib ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "GDBus++ - a glib2 D-Bus wrapper for C++";
     longDescription = ''
