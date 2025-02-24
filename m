From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dia: enable zlib in libxml2 to support gzipped archives
Date: Mon, 24 Feb 2025 13:40:54 +0000
Message-ID: <384768.patch.b7a8a56b87cc@nixpkgs.nixlore.dev>
In-Reply-To: <384768@nixpkgs.nixlore.dev>
References: <384768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384768/commits/b7a8a56b87cc16a6c9f1ac61031393db5879dfe7
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dia/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/dia/package.nix b/pkgs/by-name/di/dia/package.nix
index 6331ed8b496b..fbb11047880d 100644
--- a/pkgs/by-name/di/dia/package.nix
+++ b/pkgs/by-name/di/dia/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation {
     [
       graphene
       gtk3
-      libxml2
+      (libxml2.override { zlibSupport = true; })
       python3
       poppler
     ]
