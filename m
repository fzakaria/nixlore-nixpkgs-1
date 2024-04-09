From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] ethercat: package SystemD unit file
Date: Tue, 09 Apr 2024 22:49:01 +0000
Message-ID: <302959.patch.7770c3caa708@nixpkgs.nixlore.dev>
In-Reply-To: <302959@nixpkgs.nixlore.dev>
References: <302959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302959/commits/7770c3caa70891b186ce6386f0172269bf62c589
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/ethercat/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/et/ethercat/package.nix b/pkgs/by-name/et/ethercat/package.nix
index ee919ae4d9ec..de80d14438a5 100644
--- a/pkgs/by-name/et/ethercat/package.nix
+++ b/pkgs/by-name/et/ethercat/package.nix
@@ -6,6 +6,7 @@
   fetchFromGitLab,
   gitUpdater,
   pkg-config,
+  systemdMinimal,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "ethercat";
@@ -25,6 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
+  buildInputs = [ systemdMinimal ];
+
   outputs = [
     "bin"
     "dev"
@@ -36,6 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
     "--enable-userlib=yes"
     "--enable-kernel=no"
 
+    "--with-systemdsystemunitdir=$$out/lib/systemd/system"
+
     # Features
     "--enable-eoe=yes"
     "--enable-cycles=yes"
