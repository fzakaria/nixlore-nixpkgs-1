From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whitesur-kde: 2022-05-01-unstable-2024-11-01 -> 2024-11-18
Date: Tue, 19 Nov 2024 19:31:54 +0000
Message-ID: <357368.patch.db29b761820c@nixpkgs.nixlore.dev>
In-Reply-To: <357368@nixpkgs.nixlore.dev>
References: <357368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357368/commits/db29b761820cfde69a6f5a154ab3dc766bec608d
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vinceliuice/whitesur-kde/compare/efba411e11f8f4d3219bffb393d25afae62eacf2...2024-11-18
---
 pkgs/data/themes/whitesur-kde/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/data/themes/whitesur-kde/default.nix b/pkgs/data/themes/whitesur-kde/default.nix
index 2a7cada3a46a..b85767e631b3 100644
--- a/pkgs/data/themes/whitesur-kde/default.nix
+++ b/pkgs/data/themes/whitesur-kde/default.nix
@@ -1,7 +1,7 @@
 { lib
 , stdenvNoCC
 , fetchFromGitHub
-, unstableGitUpdater
+, gitUpdater
 }:
 
 # NOTE:
@@ -25,14 +25,14 @@
 #     ];
 # };
 
-stdenvNoCC.mkDerivation {
+stdenvNoCC.mkDerivation rec {
   pname = "whitesur-kde";
-  version = "2022-05-01-unstable-2024-11-01";
+  version = "2024-11-18";
 
   src = fetchFromGitHub {
     owner = "vinceliuice";
     repo = "whitesur-kde";
-    rev = "efba411e11f8f4d3219bffb393d25afae62eacf2";
+    rev = version;
     hash = "sha256-052mKpf8e5pSecMzaWB3McOZ/uAqp/XGJjcVWnlKPLE=";
   };
 
@@ -65,7 +65,7 @@ stdenvNoCC.mkDerivation {
     runHook postInstall
   '';
 
-  passthru.updateScript = unstableGitUpdater { };
+  passthru.updateScript = gitUpdater { };
 
   meta = {
     description = "MacOS big sur like theme for KDE Plasma desktop";
