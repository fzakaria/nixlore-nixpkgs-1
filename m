From: "James Atkins" <james@jamesatkins.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] archivebox: add SingleFile
Date: Mon, 02 Dec 2024 19:17:33 +0000
Message-ID: <361180.patch.8e81cf4763e0@nixpkgs.nixlore.dev>
In-Reply-To: <361180@nixpkgs.nixlore.dev>
References: <361180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361180/commits/8e81cf4763e08a8bfabadb4a21743ba8192a7162
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 018bd5d268087e3baeb1d95e5a2ad03dc25770e2)
---
 pkgs/by-name/ar/archivebox/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ar/archivebox/package.nix b/pkgs/by-name/ar/archivebox/package.nix
index 37fbb8d87708..52f5b6275265 100644
--- a/pkgs/by-name/ar/archivebox/package.nix
+++ b/pkgs/by-name/ar/archivebox/package.nix
@@ -7,6 +7,7 @@
 , wget
 , git
 , ripgrep
+, single-file-cli
 , postlight-parser
 , readability-extractor
 , chromium
@@ -90,6 +91,7 @@ python.pkgs.buildPythonApplication rec {
     "--set WGET_BINARY ${lib.meta.getExe wget}"
     "--set GIT_BINARY ${lib.meta.getExe git}"
     "--set YOUTUBEDL_BINARY ${lib.meta.getExe python.pkgs.yt-dlp}"
+    "--set SINGLEFILE_BINARY ${lib.meta.getExe single-file-cli}"
   ] ++ (if (lib.meta.availableOn stdenv.hostPlatform chromium) then [
     "--set CHROME_BINARY ${chromium}/bin/chromium-browser"
   ] else [
