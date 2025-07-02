From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] gost: add updateScript
Date: Wed, 02 Jul 2025 06:32:38 +0000
Message-ID: <421691.patch.f694c03a8612@nixpkgs.nixlore.dev>
In-Reply-To: <421691@nixpkgs.nixlore.dev>
References: <421691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421691/commits/f694c03a8612606bd1a97463d8745316dde2778f
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gost/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/go/gost/package.nix b/pkgs/by-name/go/gost/package.nix
index 5566540650b6..c185600f9fca 100644
--- a/pkgs/by-name/go/gost/package.nix
+++ b/pkgs/by-name/go/gost/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   buildGoModule,
   versionCheckHook,
+  nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
@@ -30,6 +31,8 @@ buildGoModule (finalAttrs: {
 
   versionCheckProgramArg = "-V";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Simple tunnel written in golang";
     homepage = "https://github.com/go-gost/gost";
