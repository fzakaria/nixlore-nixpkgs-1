From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] tinyssh: remove use of with lib;
Date: Sat, 15 Feb 2025 19:53:14 +0000
Message-ID: <382402.patch.8605917fd318@nixpkgs.nixlore.dev>
In-Reply-To: <382402@nixpkgs.nixlore.dev>
References: <382402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382402/commits/8605917fd3186aac9461b3f4b3b204f47a8fd0d3
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinyssh/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ti/tinyssh/package.nix b/pkgs/by-name/ti/tinyssh/package.nix
index 8a3efbd50d53..32f6d9bbc9d2 100644
--- a/pkgs/by-name/ti/tinyssh/package.nix
+++ b/pkgs/by-name/ti/tinyssh/package.nix
@@ -23,12 +23,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   DESTDIR = placeholder "out";
 
-  meta = with lib; {
+  meta = {
     description = "Minimalistic SSH server";
     homepage = "https://tinyssh.org";
     changelog = "https://github.com/janmojzis/tinyssh/releases/tag/${finalAttrs.version}";
-    license = licenses.cc0;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ kaction ];
+    license = lib.licenses.cc0;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ kaction ];
   };
 })
