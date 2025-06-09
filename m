From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] freebsd.filterSource: don't build rsync with tests
Date: Mon, 09 Jun 2025 02:45:20 +0000
Message-ID: <415174.patch.a2f45eecc132@nixpkgs.nixlore.dev>
In-Reply-To: <415174@nixpkgs.nixlore.dev>
References: <415174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415174/commits/a2f45eecc1321263707bb62ca6d781d6794f1c3c
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bsd/freebsd/pkgs/filterSource.nix           | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/filterSource.nix b/pkgs/os-specific/bsd/freebsd/pkgs/filterSource.nix
index 09674056d9cd..80dad06be8f8 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/filterSource.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/filterSource.nix
@@ -21,12 +21,17 @@ in
 runCommand "${pname}-filtered-src"
   {
     nativeBuildInputs = [
-      (pkgsBuildBuild.rsync.override {
-        enableZstd = false;
-        enableXXHash = false;
-        enableOpenSSL = false;
-        enableLZ4 = false;
-      })
+      (
+        (pkgsBuildBuild.rsync.override {
+          enableZstd = false;
+          enableXXHash = false;
+          enableOpenSSL = false;
+          enableLZ4 = false;
+        }).overrideAttrs
+        {
+          doCheck = false;
+        }
+      )
     ];
   }
   ''
