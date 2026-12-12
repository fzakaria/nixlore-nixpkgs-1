From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] sieve-connect: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:23:38 +0000
Message-ID: <601311.patch.2a0f3148b488@nixpkgs.nixlore.dev>
In-Reply-To: <601311@nixpkgs.nixlore.dev>
References: <601311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601311/commits/2a0f3148b488c343d3bc329dad5215fe92f2d53c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sieve-connect/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/si/sieve-connect/package.nix b/pkgs/by-name/si/sieve-connect/package.nix
index d21649145323..3ac574e783b7 100644
--- a/pkgs/by-name/si/sieve-connect/package.nix
+++ b/pkgs/by-name/si/sieve-connect/package.nix
@@ -18,10 +18,13 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "1ghvfa5ifa68b6imh85bkmy00r93c5f9hs6d039axb73gmma580p";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
   buildInputs = [ perlPackages.perl ];
   nativeBuildInputs = [
     makeWrapper
     installShellFiles
+    perlPackages.perl # Runs repo-generate and pod2man
   ];
 
   preBuild = ''
