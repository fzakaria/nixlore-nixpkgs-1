From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxqt.lxqt-policykit: remove unused pcre dependency
Date: Sun, 27 Apr 2025 11:50:30 +0000
Message-ID: <402262.patch.878c4653e28f@nixpkgs.nixlore.dev>
In-Reply-To: <402262@nixpkgs.nixlore.dev>
References: <402262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402262/commits/878c4653e28f69c152402d14d7e234a4e235323d
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This dependency has been added in nixpkgs commit 644938aee91e0683bcc12eec4a98848b63cfd790 while upgrading from version 0.11.1 -> 0.12.0, but upstream never added a dependency on pcre. See: https://github.com/lxqt/lxqt-policykit/compare/0.11.1...0.12.0. In fact the entire upstream repo doesn't contain a mention of pcre
---
 pkgs/desktops/lxqt/lxqt-policykit/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/desktops/lxqt/lxqt-policykit/default.nix b/pkgs/desktops/lxqt/lxqt-policykit/default.nix
index 30aff45ade87..3885ba8b2538 100644
--- a/pkgs/desktops/lxqt/lxqt-policykit/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-policykit/default.nix
@@ -7,7 +7,6 @@
   liblxqt,
   libqtxdg,
   lxqt-build-tools,
-  pcre,
   pkg-config,
   polkit,
   polkit-qt-1,
@@ -42,7 +41,6 @@ stdenv.mkDerivation rec {
     kwindowsystem
     liblxqt
     libqtxdg
-    pcre
     polkit
     polkit-qt-1
     qtbase
