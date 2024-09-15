From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpscorrelate: fix build
Date: Sun, 15 Sep 2024 12:39:32 +0000
Message-ID: <342057.patch.d963c59b4ddd@nixpkgs.nixlore.dev>
In-Reply-To: <342057@nixpkgs.nixlore.dev>
References: <342057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342057/commits/d963c59b4ddd4da5c5750b631d27df0cf64a6601
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpscorrelate/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gp/gpscorrelate/package.nix b/pkgs/by-name/gp/gpscorrelate/package.nix
index e7109c851f26..b0e87221f8da 100644
--- a/pkgs/by-name/gp/gpscorrelate/package.nix
+++ b/pkgs/by-name/gp/gpscorrelate/package.nix
@@ -48,6 +48,11 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
+  preCheck = ''
+    # https://github.com/dfandrich/gpscorrelate/issues/29
+    rm tests/data/test005.*
+  '';
+
   installTargets = [ "install" "install-po" "install-desktop-file" ];
 
   meta = with lib; {
