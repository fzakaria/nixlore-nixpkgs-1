From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xbattbar: fix build with gcc 14
Date: Sun, 09 Mar 2025 23:38:30 +0000
Message-ID: <388567.patch.46c26ded520b@nixpkgs.nixlore.dev>
In-Reply-To: <388567@nixpkgs.nixlore.dev>
References: <388567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388567/commits/46c26ded520b2ba6e8c64f6e5a60c821f47834a4
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xb/xbattbar/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xb/xbattbar/package.nix b/pkgs/by-name/xb/xbattbar/package.nix
index 1775107fc744..f9e2fc3a1362 100644
--- a/pkgs/by-name/xb/xbattbar/package.nix
+++ b/pkgs/by-name/xb/xbattbar/package.nix
@@ -28,8 +28,13 @@ stdenv.mkDerivation rec {
   #   does.
   # - perl shebang patches for acpi/sys scripts
   # - unhardcode path to checker scripts
-  patchPhase = ''
-    patch -p1 < ${./sys-by-default.patch}
+  # - add missing return type in main function
+  patches = [ ./sys-by-default.patch ];
+
+  postPatch = ''
+    substituteInPlace xbattbar.c \
+      --replace-fail "main(int argc" "int main(int argc"
+
     sed -i -e "s,/usr/lib/xbattbar/,$out/libexec/," xbattbar.c
     sed -i -e "s,/usr/bin/perl,${perl}/bin/perl," xbattbar-check-acpi
     sed -i -e "s,/usr/bin/perl,${perl}/bin/perl," xbattbar-check-sys
