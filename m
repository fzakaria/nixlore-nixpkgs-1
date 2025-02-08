From: "YooLc" <dlulc@sina.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] feishu: fix broken symlink to curl
Date: Sat, 08 Feb 2025 02:50:55 +0000
Message-ID: <380267.patch.1a7364dbbf24@nixpkgs.nixlore.dev>
In-Reply-To: <380267@nixpkgs.nixlore.dev>
References: <380267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380267/commits/1a7364dbbf24d748f9b6658f3a45cc5425e2ce99
X-GitHub-Login: YooLc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/feishu/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fe/feishu/package.nix b/pkgs/by-name/fe/feishu/package.nix
index 9cc30fcf92c6..9ceb57eb3fda 100644
--- a/pkgs/by-name/fe/feishu/package.nix
+++ b/pkgs/by-name/fe/feishu/package.nix
@@ -204,7 +204,7 @@ stdenv.mkDerivation {
     # and has many dependencies that are hard to satisfy
     # e.g. openldap version 2.4
     # so replace it with our own libcurl.so
-    ln -sf ${curl}/lib/libcurl.so $out/opt/bytedance/feishu/libcurl.so
+    ln -sf ${curl.out}/lib/libcurl.so $out/opt/bytedance/feishu/libcurl.so
   '';
 
   passthru = {
