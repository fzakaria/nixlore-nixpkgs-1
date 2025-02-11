From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] xnec2c: switch to GitHub source
Date: Tue, 11 Feb 2025 16:40:41 +0000
Message-ID: <381218.patch.4e16ef2206ff@nixpkgs.nixlore.dev>
In-Reply-To: <381218@nixpkgs.nixlore.dev>
References: <381218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381218/commits/4e16ef2206ff55fc14102f50e3f54b5751f01917
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xn/xnec2c/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/xn/xnec2c/package.nix b/pkgs/by-name/xn/xnec2c/package.nix
index 4e877ab95eda..ac7d37291269 100644
--- a/pkgs/by-name/xn/xnec2c/package.nix
+++ b/pkgs/by-name/xn/xnec2c/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   autoreconfHook,
   wrapGAppsHook3,
   pkg-config,
@@ -17,9 +17,11 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "xnec2c";
   version = "4.4.16";
 
-  src = fetchurl {
-    url = "https://www.xnec2c.org/releases/${finalAttrs.pname}-v${finalAttrs.version}.tar.gz";
-    hash = "sha256-XiZi8pfmfHjGpePkRy/pF1TA+5RdxX4AGuKzG5Wqrmk=";
+  src = fetchFromGitHub {
+    owner = "KJ7LNW";
+    repo = "xnec2c";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-W8JwbCSXt5cjgncOzV1wltPnJxwWC6B29eaT8emIU9Y=";
   };
 
   nativeBuildInputs = [
