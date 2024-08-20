From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 69/85] triehash: change `${pname}` to string literal
Date: Tue, 20 Aug 2024 23:30:07 +0000
Message-ID: <336195.patch.c00f8520c6ee@nixpkgs.nixlore.dev>
In-Reply-To: <336195@nixpkgs.nixlore.dev>
References: <336195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336195/commits/c00f8520c6eee3f553206b4a5f011631a600f451
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/triehash/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/triehash/default.nix b/pkgs/tools/misc/triehash/default.nix
index 9e70db4114a5..e9d8a92e2c2e 100644
--- a/pkgs/tools/misc/triehash/default.nix
+++ b/pkgs/tools/misc/triehash/default.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     owner = "julian-klode";
-    repo = pname;
+    repo = "triehash";
     rev = "debian/0.3-3";
     hash = "sha256-LxVcYj2WKHbhNu5x/DFkxQPOYrVkNvwiE/qcODq52Lc=";
   };
@@ -30,10 +30,10 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    install -d $out/bin $out/share/doc/${pname}/ $out/share/${pname}/
+    install -d $out/bin $out/share/doc/triehash/ $out/share/triehash/
     install triehash.pl $out/bin/triehash
-    install README.md $out/share/doc/${pname}/
-    cp -r tests/ $out/share/${pname}/tests/
+    install README.md $out/share/doc/triehash/
+    cp -r tests/ $out/share/triehash/tests/
 
     runHook postInstall
   '';
