From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ags: 2.2.1 -> 2.3.0
Date: Sat, 15 Feb 2025 14:20:02 +0000
Message-ID: <382321.patch.050400f1123a@nixpkgs.nixlore.dev>
In-Reply-To: <382321@nixpkgs.nixlore.dev>
References: <382321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382321/commits/050400f1123a5672b99ea05b01df30572ebe6a63
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/ags/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ag/ags/package.nix b/pkgs/by-name/ag/ags/package.nix
index 7171970174b3..481bb38f4244 100644
--- a/pkgs/by-name/ag/ags/package.nix
+++ b/pkgs/by-name/ag/ags/package.nix
@@ -7,7 +7,6 @@
   dart-sass,
   symlinkJoin,
   fetchFromGitHub,
-  fetchpatch2,
   gjs,
   glib,
   gobject-introspection,
@@ -22,23 +21,15 @@
 }:
 buildGoModule rec {
   pname = "ags";
-  version = "2.2.1";
+  version = "2.3.0";
 
   src = fetchFromGitHub {
     owner = "Aylur";
     repo = "ags";
     tag = "v${version}";
-    hash = "sha256-snHhAgcH8hACWZFaAqHr5uXH412UrAuA603OK02MxN8=";
+    hash = "sha256-GLyNtU9A2VN22jNRHZ2OXuFfTJLh8uEVVt+ftsKUX0c=";
   };
 
-  patches = [
-    # refactor for better nix support
-    (fetchpatch2 {
-      url = "https://github.com/Aylur/ags/commit/17df94c576d0023185770f901186db427f2ec0a2.diff?full_index=1";
-      hash = "sha256-tcoifkYmXjV+ZbeAFRHuk8cVmxWMrS64syvQMGGKAVA=";
-    })
-  ];
-
   vendorHash = "sha256-Pw6UNT5YkDVz4HcH7b5LfOg+K3ohrBGPGB9wYGAQ9F4=";
   proxyVendor = true;
 
