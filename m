From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] cudaPackages.autoFixElfFiles: decrease default verbosity
Date: Thu, 21 Mar 2024 00:44:52 +0000
Message-ID: <297590.patch.a724abdad8a7@nixpkgs.nixlore.dev>
In-Reply-To: <297590@nixpkgs.nixlore.dev>
References: <297590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297590/commits/a724abdad8a78198c5958bdb51c09028d361e441
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/setup-hooks/auto-fix-elf-files.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/setup-hooks/auto-fix-elf-files.sh b/pkgs/development/cuda-modules/setup-hooks/auto-fix-elf-files.sh
index 8bf4e814471b..5be861669177 100644
--- a/pkgs/development/cuda-modules/setup-hooks/auto-fix-elf-files.sh
+++ b/pkgs/development/cuda-modules/setup-hooks/auto-fix-elf-files.sh
@@ -59,7 +59,7 @@ autoFixElfFiles() {
     elif elfHasDynamicSection "$f"; then
       # patchelf returns an error on statically linked ELF files, and in
       # practice fixing actions all involve patchelf
-      echo "autoFixElfFiles: using $fixAction to fix $f" >&2
+      (( "${NIX_DEBUG:-0}" >= 1 )) && echo "autoFixElfFiles: using $fixAction to fix $f" >&2
       $fixAction "$f"
     elif (( "${NIX_DEBUG:-0}" >= 1 )); then
       echo "autoFixElfFiles: skipping a statically-linked ELF file $f"
