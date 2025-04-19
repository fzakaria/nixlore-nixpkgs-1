From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git: fix cross compilation
Date: Sat, 19 Apr 2025 05:07:31 +0000
Message-ID: <399955.patch.c8bae4f381ed@nixpkgs.nixlore.dev>
In-Reply-To: <399955@nixpkgs.nixlore.dev>
References: <399955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399955/commits/c8bae4f381edc9cafcdd4d1e520babdb91bdeb0e
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

without perlSupport, a build-platform perl is still required to build Documentation
---
 pkgs/applications/version-management/git/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
index 974d878f264b..34b9cd70e951 100644
--- a/pkgs/applications/version-management/git/default.nix
+++ b/pkgs/applications/version-management/git/default.nix
@@ -238,7 +238,7 @@ stdenv.mkDerivation (finalAttrs: {
       # Need to build the main Git documentation before building the
       # contrib/subtree documentation, as the latter depends on the
       # asciidoc.conf file created by the former.
-      make -C Documentation "''${flagsArray[@]}"
+      make -C Documentation PERL_PATH=${lib.getExe buildPackages.perlPackages.perl} "''${flagsArray[@]}"
     ''
     + ''
       make -C contrib/subtree "''${flagsArray[@]}" all ${lib.optionalString withManual "doc"}
