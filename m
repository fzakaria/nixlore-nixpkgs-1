From: "Sam Ritchie" <samm0s@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruby-modules/gem-config: Add fix for commonmarker
Date: Tue, 09 Apr 2024 22:51:12 +0000
Message-ID: <302960.patch.b8baa4a5e88b@nixpkgs.nixlore.dev>
In-Reply-To: <302960@nixpkgs.nixlore.dev>
References: <302960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302960/commits/b8baa4a5e88bb1463ced60311e863882b780017c
X-GitHub-Login: S1M1S
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

commonmarker gem requires a rust compilation step to build correctly
---
 pkgs/development/ruby-modules/gem-config/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 45de779fcdaf..771cfa74e66c 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -27,7 +27,7 @@
 , bison, flex, pango, python3, patchelf, binutils, freetds, wrapGAppsHook, atk
 , bundler, libsass, dart-sass, libexif, libselinux, libsepol, shared-mime-info, libthai, libdatrie
 , CoreServices, DarwinTools, cctools, libtool, discount, exiv2, libepoxy, libxkbcommon, libmaxminddb, libyaml
-, cargo, rustc, rustPlatform
+, cargo, rustc, rustup, rustPlatform
 , autoSignDarwinBinariesHook, fetchpatch
 }@args:
 
@@ -121,6 +121,15 @@ in
     dependencies = [ "cocoapods" ];
   };
 
+  commonmarker = attrs: {
+    nativeBuildInputs = [ rustup libiconv ];
+    preInstall = ''
+      # use a temporarily writable HOME
+      export HOME=$TMPDIR
+      rustup default stable
+    '';
+  };
+
   curb = attrs: {
     buildInputs = [ curl ];
   };
