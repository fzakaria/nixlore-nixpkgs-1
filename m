From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/22] libsForQt5.qtbase: add fedora patch for openssl 4
Date: Thu, 10 Dec 2026 21:06:05 +0000
Message-ID: <600497.patch.971a88bdb8ad@nixpkgs.nixlore.dev>
In-Reply-To: <600497@nixpkgs.nixlore.dev>
References: <600497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600497/commits/971a88bdb8ad9549f51c5f72b237a90d4f4a699d
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210210605.ki5nW9_4f_pbu3S04ckNdZzzVpxWeOAaz6kbgSlcYVU@z>

openssl 4 makes many types opaque and makes lots of return types
constant, which needs adjustment in qt 5. fedora already did the work
with some very straightforward patches, so borrow their work.
---
 pkgs/development/libraries/qt-5/5.15/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
index 5ef17e29aa22..80c4d0a32b3a 100644
--- a/pkgs/development/libraries/qt-5/5.15/default.nix
+++ b/pkgs/development/libraries/qt-5/5.15/default.nix
@@ -52,6 +52,12 @@ let
         url = "https://salsa.debian.org/qt-kde-team/qt/qtbase/-/raw/6910758e1141f8ea65a8f2359ac30163d65bf6e2/debian/patches/cross_build_mysql.diff";
         hash = "sha256-tzmmLmMXmeDwRVjdpWekDJvSkrIIlslC12HP7XPcm3E=";
       })
+      # use appropriate accessors for types made opaque and preserve constness
+      (fetchpatch {
+        name = "openssl4-compat.patch";
+        url = "https://src.fedoraproject.org/rpms/qt5-qtbase/raw/5733a2aeafe2753113b4311536cf5a88f90df1ad/f/qtbase-openssl4-opaque-structs.patch";
+        hash = "sha256-o7DDoxYAS+wPcU4JeyGm976Llu49D+NEe2yiBwrPbhQ=";
+      })
     ];
     qtdeclarative = [
       ./qtdeclarative.patch
