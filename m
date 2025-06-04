From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] libfaketime: clean
Date: Wed, 04 Jun 2025 21:49:26 +0000
Message-ID: <414065.patch.9d2e93716cf2@nixpkgs.nixlore.dev>
In-Reply-To: <414065@nixpkgs.nixlore.dev>
References: <414065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414065/commits/9d2e93716cf28c7e54685491752f6d5af150b02d
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfaketime/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/libfaketime/package.nix b/pkgs/by-name/li/libfaketime/package.nix
index ff8cc7012712..029a24c29398 100644
--- a/pkgs/by-name/li/libfaketime/package.nix
+++ b/pkgs/by-name/li/libfaketime/package.nix
@@ -6,6 +6,12 @@
   perl,
   coreutils,
 }:
+let
+  hashes = {
+    "0.9.10" = "sha256-DYRuQmIhQu0CNEboBAtHOr/NnWxoXecuPMSR/UQ/VIQ=";
+    "0.9.11" = "sha256-a0TjHYzwbkRQyvr9Sj/DqjgLBnE1Z8kjsTQxTfGqLjE=";
+  };
+in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libfaketime";
@@ -16,12 +22,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "wolfcw";
     repo = "libfaketime";
-    rev = "v${finalAttrs.version}";
-    sha256 =
-      if stdenv.hostPlatform.isDarwin then
-        "sha256-DYRuQmIhQu0CNEboBAtHOr/NnWxoXecuPMSR/UQ/VIQ="
-      else
-        "sha256-a0TjHYzwbkRQyvr9Sj/DqjgLBnE1Z8kjsTQxTfGqLjE=";
+    tag = "v${finalAttrs.version}";
+    hash = hashes.${finalAttrs.version};
   };
 
   patches =
