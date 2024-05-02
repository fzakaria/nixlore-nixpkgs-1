From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] blanket: avoid double wrapping
Date: Thu, 02 May 2024 06:51:51 +0000
Message-ID: <308444.patch.63c883728f8a@nixpkgs.nixlore.dev>
In-Reply-To: <308444@nixpkgs.nixlore.dev>
References: <308444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308444/commits/63c883728f8a2238bfc5e7fab5af0a917a21d3e1
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: aleksana <me@aleksana.moe>
---
 pkgs/by-name/bl/blanket/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/bl/blanket/package.nix b/pkgs/by-name/bl/blanket/package.nix
index 5ec6024331cf..6171cf0f88c7 100644
--- a/pkgs/by-name/bl/blanket/package.nix
+++ b/pkgs/by-name/bl/blanket/package.nix
@@ -57,6 +57,12 @@ python3Packages.buildPythonApplication rec {
       --replace gtk-update-icon-cache gtk4-update-icon-cache
   '';
 
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
   meta = {
     description = "Listen to different sounds";
     homepage = "https://github.com/rafaelmardojai/blanket";
