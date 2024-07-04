From: "Reno Dakota" <170618376+paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/30] lomiri.lomiri-session: disable strict deps
Date: Thu, 04 Jul 2024 12:09:45 +0000
Message-ID: <324545.patch.66f7b5b5cb98@nixpkgs.nixlore.dev>
In-Reply-To: <324545@nixpkgs.nixlore.dev>
References: <324545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324545/commits/66f7b5b5cb98328a8794f839cd44d28e40e7bd7c
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build searches for executables in path to install in script. this
doesn't work with strict deps
---
 pkgs/desktops/lomiri/data/lomiri-session/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/desktops/lomiri/data/lomiri-session/default.nix b/pkgs/desktops/lomiri/data/lomiri-session/default.nix
index 351aed9de824..3a9d4fb5a105 100644
--- a/pkgs/desktops/lomiri/data/lomiri-session/default.nix
+++ b/pkgs/desktops/lomiri/data/lomiri-session/default.nix
@@ -150,8 +150,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       --replace-fail '/usr/libexec/Xwayland.lomiri' '${lib.getBin lomiri}/libexec/Xwayland.lomiri'
   '';
 
-  strictDeps = true;
-
   nativeBuildInputs = [
     cmake
     makeWrapper
