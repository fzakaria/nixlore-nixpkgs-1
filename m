From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python3Packages.brotlicffi: fix pname in src antipattern
Date: Sun, 15 Sep 2024 10:40:25 +0000
Message-ID: <342038.patch.dc1bbe43ee95@nixpkgs.nixlore.dev>
In-Reply-To: <342038@nixpkgs.nixlore.dev>
References: <342038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342038/commits/dc1bbe43ee95a265de93b5088ab50879ce929259
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And explicitly reference a tag.
---
 pkgs/development/python-modules/brotlicffi/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/brotlicffi/default.nix b/pkgs/development/python-modules/brotlicffi/default.nix
index cd9146fab7f6..25cc78647153 100644
--- a/pkgs/development/python-modules/brotlicffi/default.nix
+++ b/pkgs/development/python-modules/brotlicffi/default.nix
@@ -16,9 +16,9 @@ buildPythonPackage rec {
 
   src = fetchFromGitHub {
     owner = "python-hyper";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-oW4y1WBJ7+4XwNwwSSR0qUqN03cZYXUYQ6EAwce9dzI=";
+    repo = "brotlicffi";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-oW4y1WBJ7+4XwNwwSSR0qUqN03cZYXUYQ6EAwce9dzI=";
   };
 
   build-system = [
