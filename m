From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-crx3: fix build on darwin
Date: Sun, 23 Mar 2025 15:36:11 +0000
Message-ID: <392419.patch.3f66cd46211d@nixpkgs.nixlore.dev>
In-Reply-To: <392419@nixpkgs.nixlore.dev>
References: <392419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392419/commits/3f66cd46211dacb3ed5274828469a6ae8ad8ac67
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-crx3/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/go-crx3/package.nix b/pkgs/by-name/go/go-crx3/package.nix
index f69c3d7a508c..27767d059e11 100644
--- a/pkgs/by-name/go/go-crx3/package.nix
+++ b/pkgs/by-name/go/go-crx3/package.nix
@@ -27,7 +27,7 @@ buildGoModule (finalAttrs: {
 
   checkFlags = [
     # requires network access
-    "-skip=^TestDownloadFromWebStore$"
+    "-skip=^TestDownloadFromWebStore(|Negative)$"
   ];
 
   nativeBuildInputs = [ installShellFiles ];
