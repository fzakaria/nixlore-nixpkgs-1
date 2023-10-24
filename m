From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] liquidprompt: run preInstall and postInstall hooks
Date: Tue, 24 Oct 2023 23:38:18 +0000
Message-ID: <263246.patch.22277f627434@nixpkgs.nixlore.dev>
In-Reply-To: <263246@nixpkgs.nixlore.dev>
References: <263246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263246/commits/22277f6274343e91a730c30496c51e67a70b7e34
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/liquidprompt/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/shells/liquidprompt/default.nix b/pkgs/shells/liquidprompt/default.nix
index 07da18265917..13156562731a 100644
--- a/pkgs/shells/liquidprompt/default.nix
+++ b/pkgs/shells/liquidprompt/default.nix
@@ -13,6 +13,8 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
   installPhase = ''
+    runHook preInstall
+
     install -D -m 0444 liquidprompt $out/bin/liquidprompt
     install -D -m 0444 liquidpromptrc-dist $out/share/doc/liquidprompt/liquidpromptrc-dist
     install -D -m 0444 liquid.theme $out/share/doc/liquidprompt/liquid.theme
@@ -21,6 +23,8 @@ stdenv.mkDerivation rec {
       $out/share/zsh/plugins/liquidprompt/liquidprompt.plugin.zsh
     install -D -m 0444 liquidprompt \
       $out/share/zsh/plugins/liquidprompt/liquidprompt
+
+    runHook postInstall
   '';
 
   passthru.updateScript = gitUpdater { };
