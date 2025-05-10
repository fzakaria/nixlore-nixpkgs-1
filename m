From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snappy: revert "1.2.1 -> 1.2.2"
Date: Sat, 10 May 2025 12:21:42 +0000
Message-ID: <405879.patch.3b0374eb637c@nixpkgs.nixlore.dev>
In-Reply-To: <405879@nixpkgs.nixlore.dev>
References: <405879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405879/commits/3b0374eb637ce2310218af0f36f4d7b25182ebb3
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit f8f070bd4479bd9663ec842e36d640d06722320b.

Update caused `arrow-cpp` build regression: https://hydra.nixos.org/build/296807834/nixlog/2/tail

  CMake Error at src/arrow/CMakeLists.txt:616 (target_link_libraries):
    Cannot find source file:

      /nix/store/b89ii782h8lna88nwrna05pchccx2rpk-snappy-1.2.2/include/snappy-c.h
---
 pkgs/by-name/sn/snappy/package.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sn/snappy/package.nix b/pkgs/by-name/sn/snappy/package.nix
index 352dbc4b52df..cb6c6e559b89 100644
--- a/pkgs/by-name/sn/snappy/package.nix
+++ b/pkgs/by-name/sn/snappy/package.nix
@@ -3,20 +3,32 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  fetchpatch,
   static ? stdenv.hostPlatform.isStatic,
 }:
 
 stdenv.mkDerivation rec {
   pname = "snappy";
-  version = "1.2.2";
+  version = "1.2.1";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "snappy";
     rev = version;
-    hash = "sha256-bMZD8EI9dvDGupfos4hi/0ShBkrJlI5Np9FxE6FfrNE=";
+    hash = "sha256-IzKzrMDjh+Weor+OrKdX62cAKYTdDXgldxCgNE2/8vk=";
   };
 
+  patches = [
+    # Re-enable RTTI, without which other applications can't subclass
+    # snappy::Source (this breaks Ceph, as one example)
+    # https://tracker.ceph.com/issues/53060
+    # https://build.opensuse.org/package/show/openSUSE:Factory/snappy
+    (fetchpatch {
+      url = "https://build.opensuse.org/public/source/openSUSE:Factory/snappy/reenable-rtti.patch?rev=a759aa6fba405cd40025e3f0ab89941d";
+      sha256 = "sha256-RMuM5yd6zP1eekN/+vfS54EyY4cFbGDVor1E1vj3134=";
+    })
+  ];
+
   outputs = [
     "out"
     "dev"
