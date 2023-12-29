From: "Dixon Sean Low Yan Feng" <dixonseanlow@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] material-design-icons: add update script
Date: Fri, 29 Dec 2023 13:31:18 +0000
Message-ID: <277542.patch.b24ce6e15d9e@nixpkgs.nixlore.dev>
In-Reply-To: <277542@nixpkgs.nixlore.dev>
References: <277542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277542/commits/b24ce6e15d9e771360c8c99f08d3b780751145d9
X-GitHub-Login: dixslyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/material-design-icons/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/material-design-icons/default.nix b/pkgs/data/fonts/material-design-icons/default.nix
index 1a6537a0096f..433b2464a3ff 100644
--- a/pkgs/data/fonts/material-design-icons/default.nix
+++ b/pkgs/data/fonts/material-design-icons/default.nix
@@ -1,4 +1,8 @@
-{ lib, fetchFromGitHub, stdenvNoCC }:
+{ lib
+, fetchFromGitHub
+, stdenvNoCC
+, nix-update-script
+}:
 
 stdenvNoCC.mkDerivation rec {
   pname = "material-design-icons";
@@ -24,6 +28,8 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "7000+ Material Design Icons from the Community";
     longDescription = ''
