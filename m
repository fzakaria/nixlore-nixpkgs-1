From: "Marcel" <47798787+Supermarcel10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] - Attempt to add kissat backend
Date: Sun, 20 Apr 2025 09:18:52 +0000
Message-ID: <400299.patch.bcfb7ad7827f@nixpkgs.nixlore.dev>
In-Reply-To: <400299@nixpkgs.nixlore.dev>
References: <400299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400299/commits/bcfb7ad7827f6b6da5038d95100d94473be4c1ad
X-GitHub-Login: Supermarcel10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitwuzla/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/bi/bitwuzla/package.nix b/pkgs/by-name/bi/bitwuzla/package.nix
index 4fb78ff4e646..7ee73038d5b1 100644
--- a/pkgs/by-name/bi/bitwuzla/package.nix
+++ b/pkgs/by-name/bi/bitwuzla/package.nix
@@ -40,6 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     cadical
     cryptominisat
+    kissat
     btor2tools
     symfpu
     gmp
@@ -51,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     # but setting it to shared works even in pkgsStatic
     "-Ddefault_library=shared"
     "-Dcryptominisat=true"
+    "-Dkissat=true"
 
     (lib.strings.mesonEnable "testing" finalAttrs.finalPackage.doCheck)
   ];
@@ -77,6 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
     set -euxo pipefail;
     $out/bin/bitwuzla -S cms -j 3 -m file.smt2 | tee /dev/stderr | grep $needle;
     $out/bin/bitwuzla -S cadical -m file.smt2 | tee /dev/stderr | grep $needle;
+    $out/bin/bitwuzla -S kissat -m file.smt2 | tee /dev/stderr | grep $needle;
     )
 
     runHook postInstallCheck
