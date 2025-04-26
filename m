From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openvpn3: add `passthru.updateScript`
Date: Sat, 26 Apr 2025 14:17:22 +0000
Message-ID: <402044.patch.83f86863280f@nixpkgs.nixlore.dev>
In-Reply-To: <402044@nixpkgs.nixlore.dev>
References: <402044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402044/commits/83f86863280f5af909c7886f0af334ec0e050927
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openvpn3/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openvpn3/package.nix b/pkgs/by-name/op/openvpn3/package.nix
index cf25ba7abce8..e6055468bc69 100644
--- a/pkgs/by-name/op/openvpn3/package.nix
+++ b/pkgs/by-name/op/openvpn3/package.nix
@@ -22,12 +22,12 @@
   gdbuspp,
   cmake,
   git,
+  nix-update-script,
   enableSystemdResolved ? true,
 }:
 
 stdenv.mkDerivation rec {
   pname = "openvpn3";
-  # also update openvpn3-core
   version = "24.1";
 
   src = fetchFromGitHub {
@@ -114,6 +114,8 @@ stdenv.mkDerivation rec {
 
   NIX_LDFLAGS = "-lpthread";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "OpenVPN 3 Linux client";
     license = lib.licenses.agpl3Plus;
