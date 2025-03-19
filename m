From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] druid: fix broken symlink
Date: Wed, 19 Mar 2025 12:01:03 +0000
Message-ID: <391263.patch.2f5bd7c8c274@nixpkgs.nixlore.dev>
In-Reply-To: <391263@nixpkgs.nixlore.dev>
References: <391263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391263/commits/2f5bd7c8c274e6736eda5bca501f23bedab75b63
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was a dangling symlink left, which was caused by
19396e31aa52154f8c3e653319f0ef5dc8c40742 renaming the .jar file. This
was turned into an error by #370750, causing the build to fail.
---
 pkgs/by-name/dr/druid/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dr/druid/package.nix b/pkgs/by-name/dr/druid/package.nix
index 76101c55a26b..b64655fae3e8 100644
--- a/pkgs/by-name/dr/druid/package.nix
+++ b/pkgs/by-name/dr/druid/package.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
     mkdir $out
     mv * $out
-    ${optionalString mysqlSupport "ln -s ${mysql_jdbc}/share/java/mysql-connector-java.jar $out/extensions/mysql-metadata-storage"}
+    ${optionalString mysqlSupport "ln -s ${mysql_jdbc}/share/java/mysql-connector-j.jar $out/extensions/mysql-metadata-storage"}
     ${finalAttrs.loadExtensions}
     ${finalAttrs.loadJars}
     runHook postInstall
