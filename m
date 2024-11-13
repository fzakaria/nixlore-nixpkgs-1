From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] torrenttools: patch for `fmt_9`
Date: Wed, 13 Nov 2024 00:17:51 +0000
Message-ID: <355554.patch.a6cc0e112322@nixpkgs.nixlore.dev>
In-Reply-To: <355554@nixpkgs.nixlore.dev>
References: <355554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355554/commits/a6cc0e1123228f4cda8a852104748c8e8459251f
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It’d take more work to get this working with the latest version,
and this project seems abandoned, so I didn’t bother for now.
---
 pkgs/tools/misc/torrenttools/default.nix |  4 ++++
 pkgs/tools/misc/torrenttools/fmt-9.patch | 29 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +-
 3 files changed, 34 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/tools/misc/torrenttools/fmt-9.patch

diff --git a/pkgs/tools/misc/torrenttools/default.nix b/pkgs/tools/misc/torrenttools/default.nix
index 6daa39dd7e73..3a634ec17373 100644
--- a/pkgs/tools/misc/torrenttools/default.nix
+++ b/pkgs/tools/misc/torrenttools/default.nix
@@ -54,6 +54,10 @@ stdenv.mkDerivation rec {
   ];
   sourceRoot = "torrenttools";
 
+  patches = [
+    ./fmt-9.patch
+  ];
+
   postUnpack = ''
     cp -pr cliprogress torrenttools/external/cliprogress
     cp -pr dottorrent torrenttools/external/dottorrent
diff --git a/pkgs/tools/misc/torrenttools/fmt-9.patch b/pkgs/tools/misc/torrenttools/fmt-9.patch
new file mode 100644
index 000000000000..5bdc666d4bd2
--- /dev/null
+++ b/pkgs/tools/misc/torrenttools/fmt-9.patch
@@ -0,0 +1,29 @@
+diff --git a/include/file_matcher.hpp b/include/file_matcher.hpp
+index c10c7be405..b67baec0ef 100644
+--- a/include/file_matcher.hpp
++++ b/include/file_matcher.hpp
+@@ -47,7 +47,7 @@
+         }
+ 
+         std::string error;
+-        std::string pattern = ".*.{}$"_format(extension);
++        std::string pattern = fmt::format(".*.{}$", extension);
+         file_include_list_.Add(pattern, &error);
+         file_include_list_empty_ = false;
+         Ensures(error.empty());
+@@ -62,7 +62,7 @@
+         }
+ 
+         std::string error;
+-        std::string pattern = ".*\\.{}$"_format(extension);
++        std::string pattern = fmt::format(".*\\.{}$", extension);
+         file_exclude_list_.Add(pattern, &error);
+         file_exclude_list_empty_ = false;
+         Ensures(error.empty());
+@@ -243,4 +243,4 @@
+ };
+ 
+ 
+-} // namespace torrenttools
+\ No newline at end of file
++} // namespace torrenttools
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1ccc96816311..bb4d737a652d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16147,7 +16147,7 @@ with pkgs;
   };
 
   torrenttools = callPackage ../tools/misc/torrenttools {
-    fmt = fmt_8;
+    fmt = fmt_9;
   };
 
   tony = libsForQt5.callPackage ../applications/audio/tony { };
