From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] [squashme] elaborate comment on unpack-bootstrap-files.sh
Date: Sat, 20 Jul 2024 04:35:56 +0000
Message-ID: <328582.patch.8d347301212d@nixpkgs.nixlore.dev>
In-Reply-To: <328582@nixpkgs.nixlore.dev>
References: <328582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328582/commits/8d347301212df2d4e7509396e858c9a0555e5792
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/freebsd/unpack-bootstrap-files.sh | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/freebsd/unpack-bootstrap-files.sh b/pkgs/stdenv/freebsd/unpack-bootstrap-files.sh
index a1de70d1886b..dfbf860ac8c9 100644
--- a/pkgs/stdenv/freebsd/unpack-bootstrap-files.sh
+++ b/pkgs/stdenv/freebsd/unpack-bootstrap-files.sh
@@ -30,7 +30,8 @@ export PATH=$out/bin
 # sanity check
 $out/bin/true || exit 1
 
-# scorched earth
+# meticulously replace every nix store path with the right one
+# to work with binaries, make sure the path remains the same length by prefixing pathsep chars
 for f in $(find $out -type f); do
     while true; do
         BADMAN="$(strings $f | grep -o '/nix/store/.*' | grep -v "$out" | head -n1)"
