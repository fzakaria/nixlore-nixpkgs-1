From: "tjkeller-xyz" <tjkeller-xyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Mesa: backport dril patch fixes: #342763 and #28215
Date: Sun, 02 Mar 2025 19:08:37 +0000
Message-ID: <386450.patch.62c722a8083f@nixpkgs.nixlore.dev>
In-Reply-To: <386450@nixpkgs.nixlore.dev>
References: <386450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386450/commits/62c722a8083ff6d3cc44805ec9a3ea72225f8426
X-GitHub-Login: tjkeller-xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mesa/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index fb5f6b1d817c..cccde4eae298 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -140,6 +140,12 @@ in stdenv.mkDerivation {
 
   patches = [
     ./opencl.patch
+
+    # backport dril fix for #342763 and #282155
+    (fetchpatch {
+      url = "https://gitlab.freedesktop.org/mesa/mesa/-/commit/4ecd183c563670c5c3ab371d6b5596ecabbe6fad.diff";
+      hash = "sha256-AXXp1MHXEsvua1SyzQUbQLVqaA4Iw1yziqvAce+UkxQ=";
+    })
   ];
 
   postPatch = ''
