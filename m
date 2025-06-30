From: "hellodword" <46193371+hellodword@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxml2: Fix MinGW Build
Date: Mon, 30 Jun 2025 14:41:25 +0000
Message-ID: <421265.patch.54c298cc6a14@nixpkgs.nixlore.dev>
In-Reply-To: <421265@nixpkgs.nixlore.dev>
References: <421265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421265/commits/54c298cc6a148c7ee45ce861cb20730e865b43da
X-GitHub-Login: hellodword
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libxml2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
index b24fa3eeacd6..e64851bb6d83 100644
--- a/pkgs/development/libraries/libxml2/default.nix
+++ b/pkgs/development/libraries/libxml2/default.nix
@@ -82,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
     [
       findXMLCatalogs
     ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    ++ lib.optionals (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isMinGW) [
       libiconv
     ]
     ++ lib.optionals icuSupport [
