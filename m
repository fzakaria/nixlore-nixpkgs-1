From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] home-assistant: fetch aiohttp from GitHub
Date: Tue, 21 Nov 2023 11:06:10 +0000
Message-ID: <268935.patch.2a503a207213@nixpkgs.nixlore.dev>
In-Reply-To: <268935@nixpkgs.nixlore.dev>
References: <268935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268935/commits/2a503a2072136891556a4ac528933d5f33d3344a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 04485f013993..4bad21bffb65 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -2,6 +2,7 @@
 , lib
 , callPackage
 , fetchFromGitHub
+, fetchpatch
 , fetchPypi
 , python311
 , substituteAll
@@ -43,11 +44,23 @@ let
       # https://github.com/home-assistant/core/pull/101913
       aiohttp = super.aiohttp.overridePythonAttrs (old: rec {
         version = "3.8.5";
-        src = fetchPypi {
-          inherit (old) pname;
-          inherit version;
-          hash = "sha256-uVUuxSzBR9vxlErHrJivdgLlHqLc0HbtGUyjwNHH0Lw=";
+        src = fetchFromGitHub {
+          owner = "aio-libs";
+          repo = "aiohttp";
+          rev = "refs/tags/v${version}";
+          hash = "sha256-rsI26JtlGFjSc2jZqfUiIwtT8AwSd+5tICK+VTxuSGg=";
         };
+        patches = old.patches ++ [
+          (fetchpatch {
+            # https://github.com/aio-libs/aiohttp/pull/7260
+            # Merged upstream, should be dropped once updated to 3.9.0
+            url = "https://github.com/aio-libs/aiohttp/commit/7dcc235cafe0c4521bbbf92f76aecc82fee33e8b.patch";
+            hash = "sha256-ZzhlE50bmA+e2XX2RH1FuWQHZIAa6Dk/hZjxPoX5t4g=";
+          })
+        ];
+        nativeCheckInputs = old.nativeCheckInputs ++ (with self; [
+          freezegun
+        ]);
       });
 
       aiowatttime = super.aiowatttime.overridePythonAttrs (oldAttrs: rec {
