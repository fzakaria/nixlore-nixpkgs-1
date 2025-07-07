From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pphack: migrate to finalAttrs
Date: Mon, 07 Jul 2025 22:42:47 +0000
Message-ID: <423329.patch.c18fdfa1f04a@nixpkgs.nixlore.dev>
In-Reply-To: <423329@nixpkgs.nixlore.dev>
References: <423329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423329/commits/c18fdfa1f04abec54202b3960025fc3679ff808c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pp/pphack/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pp/pphack/package.nix b/pkgs/by-name/pp/pphack/package.nix
index d6ad3b3e9361..82ea5c824af4 100644
--- a/pkgs/by-name/pp/pphack/package.nix
+++ b/pkgs/by-name/pp/pphack/package.nix
@@ -4,14 +4,14 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "pphack";
   version = "0.1.0";
 
   src = fetchFromGitHub {
     owner = "edoardottt";
     repo = "pphack";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-SWMY+t8NzbUqAeLsqia5KAXXOjoMRMZVVa8YdTLcG5A=";
   };
 
@@ -25,9 +25,9 @@ buildGoModule rec {
   meta = {
     description = "Client-Side Prototype Pollution Scanner";
     homepage = "https://github.com/edoardottt/pphack";
-    changelog = "https://github.com/edoardottt/pphack/releases/tag/${src.tag}";
+    changelog = "https://github.com/edoardottt/pphack/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "pphack";
   };
-}
+})
