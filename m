From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/networking/zerotierone/default.nix
Date: Sun, 26 May 2024 10:35:55 +0000
Message-ID: <314824.patch.2d02bb69f6fd@nixpkgs.nixlore.dev>
In-Reply-To: <314824@nixpkgs.nixlore.dev>
References: <314824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314824/commits/2d02bb69f6fde68aae2043b33bae0de39a727e6b
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/zerotierone/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/zerotierone/default.nix b/pkgs/tools/networking/zerotierone/default.nix
index 1070f627fc5c..fa2c86d6f83a 100644
--- a/pkgs/tools/networking/zerotierone/default.nix
+++ b/pkgs/tools/networking/zerotierone/default.nix
@@ -72,8 +72,8 @@ in stdenv.mkDerivation {
   # explicitly defined. The build-system however expects target/release. Hence we just symlink from
   # the latter to the former.
   preBuild = ''
-    mkdir --parent -- rustybits/target/release
-    ln --relative --symbolic -- \
+    mkdir -p rustybits/target/release
+    ln -rs \
       ./rustybits/target/${stdenv.hostPlatform.rust.rustcTarget}/release/libzeroidc.a \
       ./rustybits/target/release/
   '';
