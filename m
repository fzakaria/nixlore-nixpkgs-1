From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release: build insecure packages
Date: Sat, 26 Oct 2024 12:48:10 +0000
Message-ID: <351429.patch.de55a7d0cdc2@nixpkgs.nixlore.dev>
In-Reply-To: <351429@nixpkgs.nixlore.dev>
References: <351429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351429/commits/de55a7d0cdc22b9bbacc1325e4b22752e1756700
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index bf69d13c98f1..e311e8fabb22 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -30,12 +30,8 @@
   # Attributes passed to nixpkgs. Don't build packages marked as unfree.
 , nixpkgsArgs ? { config = {
     allowUnfree = false;
+    allowInsecure = true;
     inHydra = true;
-    # Exceptional unsafe packages that we still build and distribute,
-    # so users choosing to allow don't have to rebuild them every time.
-    permittedInsecurePackages = [
-      "olm-3.2.16" # see PR #347899
-    ];
   }; }
 
   # This flag, if set to true, will inhibit the use of `mapTestOn`
