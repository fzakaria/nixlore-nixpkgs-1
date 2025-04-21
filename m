From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffmpeg-normalize: 1.28.3 -> 1.31.3
Date: Mon, 21 Apr 2025 23:33:14 +0000
Message-ID: <400686.patch.12a4a8943386@nixpkgs.nixlore.dev>
In-Reply-To: <400686@nixpkgs.nixlore.dev>
References: <400686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400686/commits/12a4a8943386874b7de20363340d442119993fb2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ff/ffmpeg-normalize/package.nix | 24 +++++++++++++-------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ff/ffmpeg-normalize/package.nix b/pkgs/by-name/ff/ffmpeg-normalize/package.nix
index bcfc78b66e9c..4ffaeca2b432 100644
--- a/pkgs/by-name/ff/ffmpeg-normalize/package.nix
+++ b/pkgs/by-name/ff/ffmpeg-normalize/package.nix
@@ -4,23 +4,31 @@
   fetchPypi,
   ffmpeg,
 }:
+
 python3Packages.buildPythonApplication rec {
   pname = "ffmpeg-normalize";
-  version = "1.28.3";
+  version = "1.31.3";
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-8wNPuVRQRQpFK6opgwqdKYMYmAFRqq8p/T5V9kC8QaY=";
+    inherit version;
+    pname = "ffmpeg_normalize";
+    hash = "sha256-sewDSBUX6gCZSIHeRtpx5fQGtOKN8OWZKrtCF2bgI9Y=";
   };
 
-  propagatedBuildInputs = [
-    ffmpeg
-    python3Packages.ffmpeg-progress-yield
-  ];
-  dependencies = with python3Packages; [ colorlog ];
+  dependencies =
+    with python3Packages;
+    [
+      colorlog
+      ffmpeg-progress-yield
+    ]
+    ++ [ ffmpeg ];
 
   checkPhase = ''
+    runHook preCheck
+
     $out/bin/ffmpeg-normalize --help > /dev/null
+
+    runHook postCheck
   '';
 
   meta = {
