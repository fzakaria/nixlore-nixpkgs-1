From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pdfcpu: Use a grep-less version parts identification
Date: Tue, 22 Apr 2025 13:47:39 +0000
Message-ID: <400851.patch.d080e470f73a@nixpkgs.nixlore.dev>
In-Reply-To: <400851@nixpkgs.nixlore.dev>
References: <400851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400851/commits/d080e470f73a7711b06086f71465b701aae99d38
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdfcpu/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pd/pdfcpu/package.nix b/pkgs/by-name/pd/pdfcpu/package.nix
index 4c538e198f49..5d85522796a4 100644
--- a/pkgs/by-name/pd/pdfcpu/package.nix
+++ b/pkgs/by-name/pd/pdfcpu/package.nix
@@ -60,9 +60,14 @@ buildGoModule rec {
   # `versionCheckHook` uses --ignore-environment
   installCheckPhase = ''
     echo checking the version print of pdfcpu
-    $out/bin/pdfcpu version | grep ${version}
-    $out/bin/pdfcpu version | grep -q $(cat COMMIT | cut -c1-8)
-    $out/bin/pdfcpu version | grep -q $(cat SOURCE_DATE)
+    versionOutput="$($out/bin/pdfcpu version)"
+    for part in ${version} $(cat COMMIT | cut -c1-8) $(cat SOURCE_DATE); do
+      if [[ ! "$versionOutput" =~ "$part" ]]; then
+          echo version output did not contain expected part $part . Output was:
+          echo "$versionOutput"
+          exit 3
+      fi
+    done
   '';
 
   subPackages = [ "cmd/pdfcpu" ];
