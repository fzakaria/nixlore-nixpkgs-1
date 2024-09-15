From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.ffcv: mark as broken on darwin
Date: Sun, 15 Sep 2024 19:58:59 +0000
Message-ID: <342135.patch.44c966831ea8@nixpkgs.nixlore.dev>
In-Reply-To: <342135@nixpkgs.nixlore.dev>
References: <342135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342135/commits/44c966831ea8d3571295587fdca708dec0d46d32
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ffcv/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/ffcv/default.nix b/pkgs/development/python-modules/ffcv/default.nix
index d9c37657adf3..344c7257024a 100644
--- a/pkgs/development/python-modules/ffcv/default.nix
+++ b/pkgs/development/python-modules/ffcv/default.nix
@@ -17,6 +17,7 @@
   psutil,
   torchvision,
   webdataset,
+  stdenv,
 }:
 
 buildPythonPackage rec {
@@ -108,5 +109,8 @@ buildPythonPackage rec {
       samuela
       djacu
     ];
+    # OSError: dlopen(libc.so.6, 0x0006): tried: '/usr/lib/libc.so.6' (no such file, not in dyld cache),
+    # 'libc.so.6' (no such file), '/usr/local/lib/libc.so.6' (no such file), '/usr/lib/libc.so.6' (no such file, not in dyld cache)
+    broken = stdenv.isDarwin;
   };
 }
