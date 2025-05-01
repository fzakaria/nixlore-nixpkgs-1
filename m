From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kryptor: mark as broken on darwin
Date: Thu, 01 May 2025 20:47:57 +0000
Message-ID: <403440.patch.aa006e004a8f@nixpkgs.nixlore.dev>
In-Reply-To: <403440@nixpkgs.nixlore.dev>
References: <403440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403440/commits/aa006e004a8fa5236e46d292ae75a906e02bc2bd
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/kryptor/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/kr/kryptor/package.nix b/pkgs/by-name/kr/kryptor/package.nix
index f1b548ca0fb4..bab6ed45f9ae 100644
--- a/pkgs/by-name/kr/kryptor/package.nix
+++ b/pkgs/by-name/kr/kryptor/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildDotnetModule,
   fetchFromGitHub,
   dotnetCorePackages,
@@ -42,5 +43,9 @@ buildDotnetModule rec {
       gepbird
     ];
     platforms = lib.platforms.all;
+    # https://hydra.nixos.org/build/286325419
+    # a libsodium.dylib file should be kept as per https://github.com/samuel-lucas6/Kryptor/releases/tag/v4.1.1
+    # upstream issue: https://github.com/dotnet/sdk/issues/45903
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
