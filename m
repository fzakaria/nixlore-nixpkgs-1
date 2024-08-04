From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xen-guest-agent: format with nixfmt-rfc-style
Date: Sun, 04 Aug 2024 17:55:11 +0000
Message-ID: <332306.patch.987cbf8c443a@nixpkgs.nixlore.dev>
In-Reply-To: <332306@nixpkgs.nixlore.dev>
References: <332306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332306/commits/987cbf8c443ad66074800d2b26332fb1cef771c3
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also adds myself as a maintainer.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/xe/xen-guest-agent/package.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/xe/xen-guest-agent/package.nix b/pkgs/by-name/xe/xen-guest-agent/package.nix
index 1b9f637bf61a..aa197665c70a 100644
--- a/pkgs/by-name/xe/xen-guest-agent/package.nix
+++ b/pkgs/by-name/xe/xen-guest-agent/package.nix
@@ -24,17 +24,23 @@ rustPlatform.buildRustPackage rec {
     RUSTFLAGS = "-L ${xen-slim.out}/lib";
   };
 
-  nativeBuildInputs = [llvmPackages.clang xen-slim.out];
+  nativeBuildInputs = [
+    llvmPackages.clang
+    xen-slim.out
+  ];
 
   postFixup = ''
     patchelf $out/bin/xen-guest-agent --add-rpath ${xen-slim.out}/lib
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Xen agent running in Linux/BSDs (POSIX) VMs";
     homepage = "https://gitlab.com/xen-project/xen-guest-agent";
-    license = licenses.agpl3Only;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [matdibu];
+    license = lib.licenses.agpl3Only;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      matdibu
+      sigmasquadron
+    ];
   };
 }
