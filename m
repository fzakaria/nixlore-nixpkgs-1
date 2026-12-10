From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libmbim: use bashNonInteractive
Date: Thu, 10 Dec 2026 11:57:27 +0000
Message-ID: <600308.patch.f5e898a4b8e4@nixpkgs.nixlore.dev>
In-Reply-To: <600308@nixpkgs.nixlore.dev>
References: <600308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600308/commits/f5e898a4b8e401f48665c6d354a3023991512bbf
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmbim/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libmbim/package.nix b/pkgs/by-name/li/libmbim/package.nix
index 2df106944486..ae690c728b20 100644
--- a/pkgs/by-name/li/libmbim/package.nix
+++ b/pkgs/by-name/li/libmbim/package.nix
@@ -9,7 +9,7 @@
   python3,
   help2man,
   bash-completion,
-  bash,
+  bashNonInteractive,
   buildPackages,
   withIntrospection ?
     lib.meta.availableOn stdenv.hostPlatform gobject-introspection
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     glib
     bash-completion
-    bash
+    bashNonInteractive # for shebangs
   ];
 
   doCheck = true;
