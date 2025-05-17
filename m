From: "Pavel Sobolev" <contact@paveloom.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] text-engine: remove the `json-glib` dependency
Date: Sat, 17 May 2025 16:07:01 +0000
Message-ID: <408034.patch.1201bb64c9d9@nixpkgs.nixlore.dev>
In-Reply-To: <408034@nixpkgs.nixlore.dev>
References: <408034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408034/commits/1201bb64c9d99659077feaede0294d1090f6e1d2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 25ba6fc46300383e72713b37fc16cc2b91a7eb0d)
---
 pkgs/by-name/te/text-engine/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/text-engine/package.nix b/pkgs/by-name/te/text-engine/package.nix
index 345a3cbb9e5f..6250ff9c88c3 100644
--- a/pkgs/by-name/te/text-engine/package.nix
+++ b/pkgs/by-name/te/text-engine/package.nix
@@ -36,10 +36,15 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libadwaita
-    json-glib
     libxml2
   ];
 
+  postPatch = ''
+    # See https://github.com/mjakeman/text-engine/pull/42
+    substituteInPlace src/meson.build \
+      --replace-fail "dependency('json-glib-1.0')," ""
+  '';
+
   meta = {
     description = "Rich text framework for GTK";
     mainProgram = "text-engine-demo";
