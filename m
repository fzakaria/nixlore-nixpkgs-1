From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bitwuzla: add simplistic installCheckPhase
Date: Tue, 31 Dec 2024 21:25:58 +0000
Message-ID: <369786.patch.08ae8278b6f9@nixpkgs.nixlore.dev>
In-Reply-To: <369786@nixpkgs.nixlore.dev>
References: <369786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369786/commits/08ae8278b6f9ebcff0a50aec829e2d7600578945
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitwuzla/package.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/by-name/bi/bitwuzla/package.nix b/pkgs/by-name/bi/bitwuzla/package.nix
index 2faf3a948406..4fb78ff4e646 100644
--- a/pkgs/by-name/bi/bitwuzla/package.nix
+++ b/pkgs/by-name/bi/bitwuzla/package.nix
@@ -59,6 +59,28 @@ stdenv.mkDerivation (finalAttrs: {
   checkInputs = [ gtest ];
   # two tests fail on darwin
   doCheck = stdenv.hostPlatform.isLinux;
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    export needle=11011110101011011011111011101111
+
+    cat > file.smt2 <<EOF
+    (declare-fun a () (_ BitVec 32))
+    (assert (= a #b$needle))
+    (check-sat)
+    (get-model)
+    EOF
+
+    # check each backend
+    (
+    set -euxo pipefail;
+    $out/bin/bitwuzla -S cms -j 3 -m file.smt2 | tee /dev/stderr | grep $needle;
+    $out/bin/bitwuzla -S cadical -m file.smt2 | tee /dev/stderr | grep $needle;
+    )
+
+    runHook postInstallCheck
+  '';
 
   meta = {
     description = "SMT solver for fixed-size bit-vectors, floating-point arithmetic, arrays, and uninterpreted functions";
