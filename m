From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] waypipe: remove use of with lib;
Date: Wed, 23 Apr 2025 13:07:30 +0000
Message-ID: <401115.patch.d18ac66cdcfa@nixpkgs.nixlore.dev>
In-Reply-To: <401115@nixpkgs.nixlore.dev>
References: <401115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401115/commits/d18ac66cdcfa6d6ba74367d25a00c0bc320064d2
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waypipe/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wa/waypipe/package.nix b/pkgs/by-name/wa/waypipe/package.nix
index 158e1733aece..64288195166d 100644
--- a/pkgs/by-name/wa/waypipe/package.nix
+++ b/pkgs/by-name/wa/waypipe/package.nix
@@ -69,7 +69,7 @@ llvmPackages.stdenv.mkDerivation rec {
     vulkan-loader
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Network proxy for Wayland clients (applications)";
     longDescription = ''
       waypipe is a proxy for Wayland clients. It forwards Wayland messages and
@@ -78,9 +78,9 @@ llvmPackages.stdenv.mkDerivation rec {
     '';
     homepage = "https://mstoeckl.com/notes/gsoc/blog.html";
     changelog = "https://gitlab.freedesktop.org/mstoeckl/waypipe/-/releases#v${version}";
-    license = licenses.mit;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ mic92 ];
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ mic92 ];
     mainProgram = "waypipe";
   };
 }
