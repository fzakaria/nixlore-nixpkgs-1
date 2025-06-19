From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpd-sima: install man page
Date: Thu, 19 Jun 2025 09:40:40 +0000
Message-ID: <418116.patch.12311b4c34a8@nixpkgs.nixlore.dev>
In-Reply-To: <418116@nixpkgs.nixlore.dev>
References: <418116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418116/commits/12311b4c34a830aad8139f32765e624aee8dec6f
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/mpd-sima/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/tools/audio/mpd-sima/default.nix b/pkgs/tools/audio/mpd-sima/default.nix
index cd8196e1b1e5..00aee5bbd83e 100644
--- a/pkgs/tools/audio/mpd-sima/default.nix
+++ b/pkgs/tools/audio/mpd-sima/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitLab,
   python-musicpd,
   requests,
+  sphinxHook,
 }:
 
 buildPythonApplication rec {
@@ -19,6 +20,16 @@ buildPythonApplication rec {
 
   format = "setuptools";
 
+  postPatch = ''
+    sed -i '/intersphinx/d' doc/source/conf.py
+  '';
+
+  nativeBuildInputs = [
+    sphinxHook
+  ];
+
+  sphinxBuilders = [ "man" ];
+
   propagatedBuildInputs = [
     requests
     python-musicpd
