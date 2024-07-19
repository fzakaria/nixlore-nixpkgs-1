From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] libsForQt5.libqofono: Add updateScript
Date: Fri, 19 Jul 2024 17:05:35 +0000
Message-ID: <328481.patch.750deacc011a@nixpkgs.nixlore.dev>
In-Reply-To: <328481@nixpkgs.nixlore.dev>
References: <328481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328481/commits/750deacc011aca493a024d7d509690a4a003d7c1
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libqofono/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/libqofono/default.nix b/pkgs/development/libraries/libqofono/default.nix
index ff72711c8a75..0522df6b86c3 100644
--- a/pkgs/development/libraries/libqofono/default.nix
+++ b/pkgs/development/libraries/libqofono/default.nix
@@ -2,6 +2,7 @@
 , substituteAll
 , mkDerivation
 , fetchFromGitLab
+, gitUpdater
 , mobile-broadband-provider-info
 , qmake
 , qtbase
@@ -48,6 +49,8 @@ mkDerivation rec {
     qtdeclarative
   ];
 
+  passthru.updateScript = gitUpdater { };
+
   meta = with lib; {
     description = "Library for accessing the ofono daemon, and declarative plugin for it";
     homepage = "https://git.sailfishos.org/mer-core/libqofono/";
