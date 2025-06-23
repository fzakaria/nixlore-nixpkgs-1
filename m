From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] deno: add output of denort binary
Date: Mon, 23 Jun 2025 13:09:07 +0000
Message-ID: <419255.patch.cbfb67f387f6@nixpkgs.nixlore.dev>
In-Reply-To: <419255@nixpkgs.nixlore.dev>
References: <419255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419255/commits/cbfb67f387f6fc06d6aee9c45331dc3eef8d30a5
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's used by the denoBuildPackage build helper to compile deno projects
into a binary.
---
 pkgs/by-name/de/deno/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
index 5ece4a05954e..dd50b4b5d654 100644
--- a/pkgs/by-name/de/deno/package.nix
+++ b/pkgs/by-name/de/deno/package.nix
@@ -204,7 +204,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   postInstall = ''
     # Remove non-essential binaries like denort and test_server
-    find $out/bin/* -not -name "deno" -delete
+    find $out/bin/* -not -name "deno" -not -name "denort" -delete
 
     ${lib.optionalString canExecute ''
       installShellCompletion --cmd deno \
