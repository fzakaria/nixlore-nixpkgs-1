From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] gnuk: replace configurePhase with configureFlags and sourceRoot
Date: Sat, 02 Nov 2024 21:16:55 +0000
Message-ID: <353217.patch.ac2bd873a34b@nixpkgs.nixlore.dev>
In-Reply-To: <353217@nixpkgs.nixlore.dev>
References: <353217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353217/commits/ac2bd873a34bad238808ff94f0a8592ff4780ea3
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/misc/gnuk/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/misc/gnuk/default.nix b/pkgs/misc/gnuk/default.nix
index 9da9e1d69af3..46a98ed19866 100644
--- a/pkgs/misc/gnuk/default.nix
+++ b/pkgs/misc/gnuk/default.nix
@@ -34,12 +34,11 @@ stdenv.mkDerivation {
     colorama
   ];
 
-  configurePhase = ''
-    cd src
-    patchShebangs configure
-    ./configure --vidpid=${vid}:${pid}
-  '';
+  sourceRoot = "${finalAttrs.src.name}/src";
+
+  configureFlags = [ "--vidpid=${vid}:${pid}" ];
 
+  # TODO: Check how many of these patches are actually needed.
   installPhase = ''
     mkdir -p $out/bin
 
