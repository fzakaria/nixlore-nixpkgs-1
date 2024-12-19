From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsoup_2_4: Fix updateScript after rename
Date: Thu, 19 Dec 2024 23:51:28 +0000
Message-ID: <366676.patch.6bb0391df896@nixpkgs.nixlore.dev>
In-Reply-To: <366676@nixpkgs.nixlore.dev>
References: <366676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366676/commits/6bb0391df896661a61b42265ec0d0dd033844b98
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes: pkgs/desktops/gnome/update.nix throwing "Cannot find attribute 'libsoup'".
---
 pkgs/development/libraries/libsoup/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/libsoup/default.nix b/pkgs/development/libraries/libsoup/default.nix
index 1598b773339b..fcbfb22197de 100644
--- a/pkgs/development/libraries/libsoup/default.nix
+++ b/pkgs/development/libraries/libsoup/default.nix
@@ -97,6 +97,7 @@ stdenv.mkDerivation rec {
 
   passthru = {
     updateScript = gnome.updateScript {
+      attrPath = "libsoup_2_4";
       packageName = pname;
       versionPolicy = "odd-unstable";
       freeze = true;
