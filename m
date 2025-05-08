From: "uku" <hi@uku.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zipline: set ffmpeg path correctly
Date: Thu, 08 May 2025 15:07:31 +0000
Message-ID: <405279.patch.74e53972c928@nixpkgs.nixlore.dev>
In-Reply-To: <405279@nixpkgs.nixlore.dev>
References: <405279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405279/commits/74e53972c928dca6ec2f4095715ff3009465812c
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zipline uses ffmpeg-fluent, which looks for the `FFMPEG_PATH` env var,
and not FFMPEG_BIN, see https://github.com/fluent-ffmpeg/node-fluent-ffmpeg/blob/master/README.md#ffmpeg-and-ffprobe
---
 pkgs/by-name/zi/zipline/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/zi/zipline/package.nix b/pkgs/by-name/zi/zipline/package.nix
index 1e53f1152a86..2bb0d44e7c5e 100644
--- a/pkgs/by-name/zi/zipline/package.nix
+++ b/pkgs/by-name/zi/zipline/package.nix
@@ -33,7 +33,8 @@ let
 
   environment = {
     NEXT_TELEMETRY_DISABLED = "1";
-    FFMPEG_BIN = lib.getExe ffmpeg;
+    FFMPEG_PATH = lib.getExe ffmpeg;
+    FFPROBE_PATH = lib.getExe' ffmpeg "ffprobe";
     PRISMA_SCHEMA_ENGINE_BINARY = lib.getExe' prisma-engines "schema-engine";
     PRISMA_QUERY_ENGINE_BINARY = lib.getExe' prisma-engines "query-engine";
     PRISMA_QUERY_ENGINE_LIBRARY = "${prisma-engines}/lib/libquery_engine.node";
