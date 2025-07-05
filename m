From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hiddify-app: fix HiddifyCli
Date: Sat, 05 Jul 2025 01:35:27 +0000
Message-ID: <422577.patch.dd3ce0ee4529@nixpkgs.nixlore.dev>
In-Reply-To: <422577@nixpkgs.nixlore.dev>
References: <422577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422577/commits/dd3ce0ee4529494f3364f63273d89c901baba194
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hiddify-app/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/hi/hiddify-app/package.nix b/pkgs/by-name/hi/hiddify-app/package.nix
index 733a709cb3eb..f85bac3d1325 100644
--- a/pkgs/by-name/hi/hiddify-app/package.nix
+++ b/pkgs/by-name/hi/hiddify-app/package.nix
@@ -141,7 +141,8 @@ flutter324.buildFlutterApplication rec {
   '';
 
   extraWrapProgramArgs = ''
-    --prefix LD_LIBRARY_PATH : $out/app/${pname}/lib
+    --prefix LD_LIBRARY_PATH : $out/app/${pname}/lib \
+    --chdir $out/app/${pname}
   '';
 
   meta = metaCommon // {
