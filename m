From: "0x5a4" <54070204+0x5a4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] use zig.src instead of manually fetching the langref
Date: Wed, 01 May 2024 11:39:40 +0000
Message-ID: <308248.patch.c49d691c2204@nixpkgs.nixlore.dev>
In-Reply-To: <308248@nixpkgs.nixlore.dev>
References: <308248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308248/commits/c49d691c22045687ee8f9521f8b864d60ff3a512
X-GitHub-Login: einetuer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/language-servers/zls/default.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/development/tools/language-servers/zls/default.nix b/pkgs/development/tools/language-servers/zls/default.nix
index f46749123667..71a9a53a3fee 100644
--- a/pkgs/development/tools/language-servers/zls/default.nix
+++ b/pkgs/development/tools/language-servers/zls/default.nix
@@ -18,13 +18,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-2iVDPUj9ExgTooDQmCCtZs3wxBe2be9xjzAk9HedPNY=";
   };
 
-  langref = fetchurl {
-    url = "https://raw.githubusercontent.com/ziglang/zig/a685ab1499d6560c523f0dbce2890dc140671e43/doc/langref.html.in";
-    hash = "sha256-7lFSfkVLOrn42nYnYyDmBkkRfM903lUUJZ5Sg+eBUpE=";
-  };
-
   zigBuildFlags = [
-    "-Dversion_data_path=${finalAttrs.langref}"
+    "-Dversion_data_path=${zig_0_12.src}/doc/langref.html.in"
   ];
 
   nativeBuildInputs = [
