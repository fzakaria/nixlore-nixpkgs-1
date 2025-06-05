From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ytdl-sub: fix updateScript
Date: Thu, 05 Jun 2025 22:13:06 +0000
Message-ID: <414352.patch.6d3b177d7da1@nixpkgs.nixlore.dev>
In-Reply-To: <414352@nixpkgs.nixlore.dev>
References: <414352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414352/commits/6d3b177d7da18cc031ad502af466f0607e838131
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ec0f23158776b89b6a3985c8c4cd6338d8f6b670)
---
 pkgs/by-name/yt/ytdl-sub/package.nix | 4 ++--
 pkgs/by-name/yt/ytdl-sub/update.sh   | 5 +++++
 2 files changed, 7 insertions(+), 2 deletions(-)
 create mode 100755 pkgs/by-name/yt/ytdl-sub/update.sh

diff --git a/pkgs/by-name/yt/ytdl-sub/package.nix b/pkgs/by-name/yt/ytdl-sub/package.nix
index ab07b43ded8f..563e872fcd8a 100644
--- a/pkgs/by-name/yt/ytdl-sub/package.nix
+++ b/pkgs/by-name/yt/ytdl-sub/package.nix
@@ -4,8 +4,8 @@
   ffmpeg,
   lib,
   versionCheckHook,
-  nix-update-script,
 }:
+
 python3Packages.buildPythonApplication rec {
   pname = "ytdl-sub";
   version = "2025.05.23";
@@ -45,7 +45,7 @@ python3Packages.buildPythonApplication rec {
   nativeCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = ./update.sh;
 
   meta = {
     homepage = "https://github.com/jmbannon/ytdl-sub";
diff --git a/pkgs/by-name/yt/ytdl-sub/update.sh b/pkgs/by-name/yt/ytdl-sub/update.sh
new file mode 100755
index 000000000000..dde9badd3023
--- /dev/null
+++ b/pkgs/by-name/yt/ytdl-sub/update.sh
@@ -0,0 +1,5 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix-update
+
+version=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sfL "https://api.github.com/repos/jmbannon/ytdl-sub/releases/latest" | jq -r .tag_name)
+nix-update --version="$version" ytdl-sub
