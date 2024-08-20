From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ardour_7: fix build with Python 3.12
Date: Tue, 20 Aug 2024 15:34:47 +0000
Message-ID: <336093.patch.e5a13527a0b3@nixpkgs.nixlore.dev>
In-Reply-To: <336093@nixpkgs.nixlore.dev>
References: <336093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336093/commits/e5a13527a0b3b92e0609e652e2c0bdb88f515d9f
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/ardour/7.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/audio/ardour/7.nix b/pkgs/applications/audio/ardour/7.nix
index 0466742b6198..d0554a21af18 100644
--- a/pkgs/applications/audio/ardour/7.nix
+++ b/pkgs/applications/audio/ardour/7.nix
@@ -3,6 +3,7 @@
 , fetchgit
 , fetchzip
 , fetchpatch
+, fetchpatch2
 , alsa-lib
 , aubio
 , boost
@@ -86,6 +87,12 @@ stdenv.mkDerivation rec {
       url = "https://github.com/Ardour/ardour/commit/e995daa37529715214c6c4a2587e4134aaaba02f.patch";
       hash = "sha256-EpXOIIObOwwcNgNma0E3nvaBad3930sagDjBpa+78WI=";
     })
+
+    # Work around itstools bug #9648
+    (fetchpatch2 {
+      url = "https://github.com/Ardour/ardour/commit/338cd09a4aa1b36b8095dfc14ab534395f9a4a92.patch?full_index=1";
+      hash = "sha256-AvV4aLdkfrxPkE4NX2ETSagq4GjEC+sHCEqdcYvL+CY=";
+    })
   ];
 
   # Ardour's wscript requires git revision and date to be available.
