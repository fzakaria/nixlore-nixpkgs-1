From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wyoming-faster-whisper: relax wyoming constraint
Date: Tue, 20 Feb 2024 04:43:25 +0000
Message-ID: <290111.patch.0df0b1b743f0@nixpkgs.nixlore.dev>
In-Reply-To: <290111@nixpkgs.nixlore.dev>
References: <290111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290111/commits/0df0b1b743f002dd6a7eb9e1a248abd46b21f005
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dependency will always be off by a minor version, because the three
projects faster-whisper, piper and openwakeword will never have perfectly
aligned releases.
---
 pkgs/tools/audio/wyoming/faster-whisper.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/audio/wyoming/faster-whisper.nix b/pkgs/tools/audio/wyoming/faster-whisper.nix
index cd1a9def0189..bbef9e081310 100644
--- a/pkgs/tools/audio/wyoming/faster-whisper.nix
+++ b/pkgs/tools/audio/wyoming/faster-whisper.nix
@@ -26,6 +26,11 @@ python3.pkgs.buildPythonApplication rec {
 
   nativeBuildInputs = with python3.pkgs; [
     setuptools
+    pythonRelaxDepsHook
+  ];
+
+  pythonRelaxDeps = [
+    "wyoming"
   ];
 
   propagatedBuildInputs = with python3.pkgs; [
