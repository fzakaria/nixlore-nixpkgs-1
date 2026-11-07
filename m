From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] furmark: 2.10.* -> 2.11.0.4
Date: Sat, 07 Nov 2026 23:52:29 +0000
Message-ID: <584748.patch.fb66f45730b5@nixpkgs.nixlore.dev>
In-Reply-To: <584748@nixpkgs.nixlore.dev>
References: <584748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584748/commits/fb66f45730b573959a85a7474483ca640f995e40
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The arm64 archive extracts to FurMark_arm64, so match the top-level
directory instead of hardcoding FurMark_linux64.

Assisted-by: OpenCode:deepseek-v4.1-flash
---
 pkgs/by-name/fu/furmark/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/fu/furmark/package.nix b/pkgs/by-name/fu/furmark/package.nix
index a32a62175467..4fc041cf1d3a 100644
--- a/pkgs/by-name/fu/furmark/package.nix
+++ b/pkgs/by-name/fu/furmark/package.nix
@@ -19,19 +19,19 @@ let
   description = "OpenGL and Vulkan Benchmark and Stress Test";
 
   versions = {
-    "x86_64-linux" = "2.10.2";
-    "aarch64-linux" = "2.10.1";
+    "x86_64-linux" = "2.11.0.4";
+    "aarch64-linux" = "2.11.0.4";
     "i686-linux" = "2.0.16";
   };
 
   sources = {
     "x86_64-linux" = {
-      url = "https://gpumagick.com/downloads/files/2025/fm2/2_10_dbc69dd0a08da5ff09169a4fc759ddaa/FurMark_${versions.x86_64-linux}_linux64.7z";
-      hash = "sha256-s9AEj9r7kBhPGPU365HgxS9tEyrm7UjLtoxD21pCrts=";
+      url = "https://gpumagick.com/downloads/files/2026/fm2/FurMark_2.11.0.4_linux64.7z";
+      hash = "sha256-Jl5uOwblyxMR8/HuuULTR9JhyAmsv02cW4To7UcKHKw=";
     };
     "aarch64-linux" = {
-      url = "https://gpumagick.com/downloads/files/2025/fm2/2_10_dbc69dd0a08da5ff09169a4fc759ddaa/FurMark_${versions.aarch64-linux}_arm64.7z";
-      hash = "sha256-XQuK6UgZOjwqpENkHVYsoiG9zyZAbNjR+65hj9dvAY8=";
+      url = "https://gpumagick.com/downloads/files/2026/fm2/FurMark_2.11.0.4_arm64.7z";
+      hash = "sha256-HhxxNHXQlNHXuvaYisKv4Vhiv0u7wt6PbzdEU1833Wo=";
     };
     "i686-linux" = {
       url = "https://gpumagick.com/downloads/files/2024/furmark2/FurMark_${versions.i686-linux}_linux32.zip";
@@ -69,8 +69,8 @@ stdenv.mkDerivation (finalAttrs: {
     7z x $src
   ''
   + lib.optionalString is7z ''
-    mv FurMark_linux64/* .
-    rmdir FurMark_linux64
+    mv FurMark_*/* .
+    rmdir FurMark_*/
   ''
   + ''
     runHook postUnpack
