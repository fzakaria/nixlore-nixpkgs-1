From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mapnik: mark darwin platforms as badPlatforms
Date: Sat, 22 Mar 2025 22:26:41 +0000
Message-ID: <392215.patch.390cc23f560d@nixpkgs.nixlore.dev>
In-Reply-To: <392215@nixpkgs.nixlore.dev>
References: <392215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392215/commits/390cc23f560dc5e551fdf23e8967f8c1295d0519
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mapnik/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/libraries/mapnik/default.nix b/pkgs/development/libraries/mapnik/default.nix
index 9a4bb7465219..5ac9522155f1 100644
--- a/pkgs/development/libraries/mapnik/default.nix
+++ b/pkgs/development/libraries/mapnik/default.nix
@@ -134,5 +134,15 @@ stdenv.mkDerivation rec {
       ];
     license = licenses.lgpl21Plus;
     platforms = platforms.all;
+
+    # 29-03-2025: On darwin, the libc++ standard library is used to compile C++ programs.
+    # 29-03-2025: Since the base template for `std::char_traits` was removed in LLVM 19,
+    # 29-03-2025: usages of `boost::u32regex` will no longer compile.
+    # 29-03-2025: Linux builds do not fail as they use libstdc++, which has not removed
+    # 29-03-2025: such `std::char_trait` declarations.
+    #
+    # 29-03-2025: See https://github.com/mapnik/mapnik/issues/4499 for more information
+    # 29-03-2025: and a Minimal Reproducible Example.
+    badPlatforms = platforms.darwin;
   };
 }
