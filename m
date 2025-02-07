From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcloud: fix build
Date: Fri, 07 Feb 2025 20:06:52 +0000
Message-ID: <380181.patch.4e2e89e516a0@nixpkgs.nixlore.dev>
In-Reply-To: <380181@nixpkgs.nixlore.dev>
References: <380181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380181/commits/4e2e89e516a06cae10513569d3a544b45bebac5a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pc/pcloud/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pc/pcloud/package.nix b/pkgs/by-name/pc/pcloud/package.nix
index d185ade66a48..a418ac534d51 100644
--- a/pkgs/by-name/pc/pcloud/package.nix
+++ b/pkgs/by-name/pc/pcloud/package.nix
@@ -114,6 +114,8 @@ stdenv.mkDerivation {
     EOF
 
     chmod +x bin/pcloud
+
+    ln -snf $out/share/icons/hicolor/512x512/apps/pcloud.png $out/app/pcloud.png
   '';
 
   meta = with lib; {
