From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] eduvpn-client: 4.4.0 -> 4.5.0
Date: Mon, 05 May 2025 09:12:47 +0000
Message-ID: <404318.patch.bb5a9136acb9@nixpkgs.nixlore.dev>
In-Reply-To: <404318@nixpkgs.nixlore.dev>
References: <404318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404318/commits/bb5a9136acb9ab46b0b81553707ea657dc6d6094
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/eduVPN/linux-app/releases/tag/4.5.0
---
 pkgs/by-name/ed/eduvpn-client/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ed/eduvpn-client/package.nix b/pkgs/by-name/ed/eduvpn-client/package.nix
index c5f26ab71b49..6286d6e841fd 100644
--- a/pkgs/by-name/ed/eduvpn-client/package.nix
+++ b/pkgs/by-name/ed/eduvpn-client/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  fetchurl,
+  fetchFromGitea,
   gdk-pixbuf,
   gobject-introspection,
   gtk3,
@@ -13,12 +13,15 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "eduvpn-client";
-  version = "4.4.0";
+  version = "4.5.0";
   format = "pyproject";
 
-  src = fetchurl {
-    url = "https://codeberg.org/eduVPN/linux-app/releases/download/${version}/python-${pname}-${version}.tar.xz";
-    hash = "sha256-IHRIjryAIeGcFqz5BMWsE0/gClaSmnwWhjc1f1c69vk=";
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "eduVPN";
+    repo = "linux-app";
+    rev = version;
+    hash = "sha256-cm1N/Z6/9zyhWBYUIUIYeB+KphHl+89MD4M9mO/tNMg=";
   };
 
   nativeBuildInputs = [
