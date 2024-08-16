From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] python-lsp-black: remove with statements
Date: Fri, 16 Aug 2024 21:30:00 +0000
Message-ID: <335232.patch.b45066a87529@nixpkgs.nixlore.dev>
In-Reply-To: <335232@nixpkgs.nixlore.dev>
References: <335232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335232/commits/b45066a87529fcde506422846d735b1c55a0a6b7
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-lsp-black/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-lsp-black/default.nix b/pkgs/development/python-modules/python-lsp-black/default.nix
index 6c3dcfbb6994..2a963148439a 100644
--- a/pkgs/development/python-modules/python-lsp-black/default.nix
+++ b/pkgs/development/python-modules/python-lsp-black/default.nix
@@ -36,11 +36,11 @@ buildPythonPackage rec {
       includes a series of patches fixing tests not yet released as 2.0.1+ version
        they are meant to keep up to date with black releases
     */
-    lib.optional (with lib; versionAtLeast black.version "24.2.0") (fetchpatch {
+    lib.optional (lib.versionAtLeast black.version "24.2.0") (fetchpatch {
       url = "https://github.com/python-lsp/python-lsp-black/commit/d43b41431379f9c9bb05fab158c4d97e6d515f8f.patch";
       hash = "sha256-38bYU27+xtA8Kq3appXTkNnkG5/XgrUJ2nQ5+yuSU2U=";
     })
-    ++ lib.optional (with lib; versionAtLeast black.version "24.3.0") (fetchpatch {
+    ++ lib.optional (lib.versionAtLeast black.version "24.3.0") (fetchpatch {
       url = "https://github.com/python-lsp/python-lsp-black/commit/9298585a9d14d25920c33b188d79e820dc98d4a9.patch";
       hash = "sha256-4u0VIS7eidVEiKRW2wc8lJVkJwhzJD/M+uuqmTtiZ7E=";
     });
