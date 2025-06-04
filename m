From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libfaketime: keep 0.9.11 on linux
Date: Wed, 04 Jun 2025 21:49:24 +0000
Message-ID: <414065.patch.3672ac8fbac7@nixpkgs.nixlore.dev>
In-Reply-To: <414065@nixpkgs.nixlore.dev>
References: <414065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414065/commits/3672ac8fbac70a29e1c76a14769fea007912daf7
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfaketime/package.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libfaketime/package.nix b/pkgs/by-name/li/libfaketime/package.nix
index 208680a40eb8..149a6f2ee5cd 100644
--- a/pkgs/by-name/li/libfaketime/package.nix
+++ b/pkgs/by-name/li/libfaketime/package.nix
@@ -9,18 +9,26 @@
 
 stdenv.mkDerivation rec {
   pname = "libfaketime";
-  version = "0.9.10";
+  # 0.9.10 break dict-db-wiktionary and quartus-prime-lite on linux,
+  # and 0.9.11 break everything on darwin
+  version = if stdenv.hostPlatform.isDarwin then "0.9.10" else "0.9.11";
 
   src = fetchFromGitHub {
     owner = "wolfcw";
     repo = "libfaketime";
     rev = "v${version}";
-    sha256 = "sha256-DYRuQmIhQu0CNEboBAtHOr/NnWxoXecuPMSR/UQ/VIQ=";
+    sha256 =
+      if stdenv.hostPlatform.isDarwin then
+        "sha256-DYRuQmIhQu0CNEboBAtHOr/NnWxoXecuPMSR/UQ/VIQ="
+      else
+        "sha256-a0TjHYzwbkRQyvr9Sj/DqjgLBnE1Z8kjsTQxTfGqLjE=";
   };
 
   patches =
     [
       ./nix-store-date.patch
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
       (fetchpatch {
         name = "0001-libfaketime.c-wrap-timespec_get-in-TIME_UTC-macro.patch";
         url = "https://github.com/wolfcw/libfaketime/commit/e0e6b79568d36a8fd2b3c41f7214769221182128.patch";
@@ -31,11 +39,9 @@ stdenv.mkDerivation rec {
         url = "https://github.com/wolfcw/libfaketime/commit/f32986867addc9d22b0fab29c1c927f079d44ac1.patch";
         hash = "sha256-fIXuxxcV9J2IcgwcwSrMo4maObkH9WYv1DC/wdtbq/g=";
       })
-    ]
-    ++ (lib.optionals stdenv.cc.isClang [
       # https://github.com/wolfcw/libfaketime/issues/277
       ./0001-Remove-unsupported-clang-flags.patch
-    ]);
+    ];
 
   postPatch = ''
     patchShebangs test src
