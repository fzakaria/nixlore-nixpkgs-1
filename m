From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmypaint: fix cross compilation, set strictDeps
Date: Sat, 21 Dec 2024 16:53:24 +0000
Message-ID: <367158.patch.ddc3a5262562@nixpkgs.nixlore.dev>
In-Reply-To: <367158@nixpkgs.nixlore.dev>
References: <367158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367158/commits/ddc3a5262562623753491188998a86d6e41773db
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmypaint/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libmypaint/package.nix b/pkgs/by-name/li/libmypaint/package.nix
index 3031b38d3493..76a98bb5f219 100644
--- a/pkgs/by-name/li/libmypaint/package.nix
+++ b/pkgs/by-name/li/libmypaint/package.nix
@@ -28,9 +28,12 @@ stdenv.mkDerivation rec {
     sha256 = "1ppgpmnhph9h8ayx9776f79a0bxbdszfw9c6bw7c3ffy2yk40178";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     autoconf
     automake
+    glib # AM_GLIB_GNU_GETTEXT
     intltool
     libtool
     pkg-config
