From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_086/100]_folly:_add_AUR_patch_for_glog_=E2=89=A5_0.7.0?=
Date: Fri, 10 Jan 2025 23:23:44 +0000
Message-ID: <372782.patch.66510453855c@nixpkgs.nixlore.dev>
In-Reply-To: <372782@nixpkgs.nixlore.dev>
References: <372782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372782/commits/66510453855c84f50f466e3171cf4db85972f97f
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/folly/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/fo/folly/package.nix b/pkgs/by-name/fo/folly/package.nix
index 3cbe8f34677f..0ee9b228d6ea 100644
--- a/pkgs/by-name/fo/folly/package.nix
+++ b/pkgs/by-name/fo/folly/package.nix
@@ -3,6 +3,7 @@
   stdenv,
 
   fetchFromGitHub,
+  fetchpatch,
 
   cmake,
   ninja,
@@ -121,6 +122,13 @@ stdenv.mkDerivation (finalAttrs: {
     # The base template for std::char_traits has been removed in LLVM 19
     # https://releases.llvm.org/19.1.0/projects/libcxx/docs/ReleaseNotes.html
     ./char_traits.patch
+
+    # <https://github.com/facebook/folly/issues/2171>
+    (fetchpatch {
+      name = "folly-fix-glog-0.7.patch";
+      url = "https://aur.archlinux.org/cgit/aur.git/plain/fix-cmake-find-glog.patch?h=folly&id=4b68f47338d4b20111e3ffa1291433120bb899f0";
+      hash = "sha256-QGNpS5UNEm+0PW9+agwUVILzpK9t020KXDGyP03OAwE=";
+    })
   ];
 
   # https://github.com/NixOS/nixpkgs/issues/144170
