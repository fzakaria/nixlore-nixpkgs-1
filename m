From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] regripper: change `${pname}` to string literal
Date: Tue, 20 Aug 2024 21:43:14 +0000
Message-ID: <336172.patch.0ddef90d39d2@nixpkgs.nixlore.dev>
In-Reply-To: <336172@nixpkgs.nixlore.dev>
References: <336172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336172/commits/0ddef90d39d20890a2277d0c0b5c01bec61d4eea
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/regripper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/regripper/package.nix b/pkgs/by-name/re/regripper/package.nix
index a8dc3d9828f7..a26a00a41d37 100644
--- a/pkgs/by-name/re/regripper/package.nix
+++ b/pkgs/by-name/re/regripper/package.nix
@@ -34,12 +34,12 @@ stdenv.mkDerivation rec {
 
     cp -aR . "$out/share/regripper/"
 
-    cat > "$out/bin/${pname}" << EOF
+    cat > "$out/bin/regripper" << EOF
     #!${runtimeShell}
     exec ${perl}/bin/perl $out/share/regripper/rip.pl "\$@"
     EOF
 
-    chmod u+x  "$out/bin/${pname}"
+    chmod u+x  "$out/bin/regripper"
 
     runHook postInstall
   '';
