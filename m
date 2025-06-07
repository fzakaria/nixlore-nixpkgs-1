From: "Seongmin Lee" <boltlessengineer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jpm: fix incorrect config paths by referencing janet store path
Date: Sat, 07 Jun 2025 18:11:23 +0000
Message-ID: <414808.patch.2bed4702a5ab@nixpkgs.nixlore.dev>
In-Reply-To: <414808@nixpkgs.nixlore.dev>
References: <414808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414808/commits/2bed4702a5ab31f6ecd5b375367c1a90a5a52f44
X-GitHub-Login: boltlessengineer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

close #373858

Signed-off-by: Seongmin Lee <boltlessengineer@proton.me>
---
 pkgs/development/interpreters/janet/jpm.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/interpreters/janet/jpm.nix b/pkgs/development/interpreters/janet/jpm.nix
index 2982822bb508..f64791256453 100644
--- a/pkgs/development/interpreters/janet/jpm.nix
+++ b/pkgs/development/interpreters/janet/jpm.nix
@@ -48,6 +48,10 @@ stdenv.mkDerivation rec {
 
     janet bootstrap.janet configs/${platformFile}
 
+    # patch default config to use janet's path instead of jpm itself
+    substituteInPlace $out/lib/janet/jpm/default-config.janet \
+      --replace-fail $out ${janet}
+
     runHook postInstall
   '';
 
@@ -55,6 +59,7 @@ stdenv.mkDerivation rec {
 
   installCheckPhase = ''
     $out/bin/jpm help
+    $out/bin/jpm show-paths
   '';
 
   meta = janet.meta // {
