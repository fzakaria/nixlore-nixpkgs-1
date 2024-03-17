From: "aprilthepink" <aprl@acab.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] fix build
Date: Sun, 17 Mar 2024 16:38:41 +0000
Message-ID: <296697.patch.19755eaf817d@nixpkgs.nixlore.dev>
In-Reply-To: <296697@nixpkgs.nixlore.dev>
References: <296697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296697/commits/19755eaf817d46389fabbb550ee39c72e2048796
X-GitHub-Login: aprilthepink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/sharkey/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/sharkey/package.nix b/pkgs/by-name/sh/sharkey/package.nix
index 9dc0bdfa2771..d98ed782727b 100644
--- a/pkgs/by-name/sh/sharkey/package.nix
+++ b/pkgs/by-name/sh/sharkey/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     assert lib.versionAtLeast nodePackages.pnpm.version "8.10.0";
     stdenvNoCC.mkDerivation {
       pname = "${finalAttrs.pname}-pnpm-deps";
-      inherit (finalAttrs) src version patches ELECTRON_SKIP_BINARY_DOWNLOAD;
+      inherit (finalAttrs) src version;
 
       nativeBuildInputs = [
         jq
