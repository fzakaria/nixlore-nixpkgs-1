From: "Jan Solanti" <jhs@psonet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] pocl: build experimental remote driver
Date: Tue, 17 Oct 2023 22:39:46 +0000
Message-ID: <261736.patch.22867a51e9f9@nixpkgs.nixlore.dev>
In-Reply-To: <261736@nixpkgs.nixlore.dev>
References: <261736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261736/commits/22867a51e9f99ad88b150fa3472013f3f1d7ecd5
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a small driver and it will only get loaded at runtime if
explicitly requested, so building it unconditionally should not cause
any trouble.
---
 pkgs/by-name/po/pocl/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/po/pocl/package.nix b/pkgs/by-name/po/pocl/package.nix
index 236b051b796d..196c4981e715 100644
--- a/pkgs/by-name/po/pocl/package.nix
+++ b/pkgs/by-name/po/pocl/package.nix
@@ -50,6 +50,8 @@ in stdenv.mkDerivation (finalAttrs: {
     "-DENABLE_ICD=ON"
     "-DCLANG=${clangWrapped}/bin/clang"
     "-DCLANGXX=${clangWrapped}/bin/clang++"
+    "-DENABLE_REMOTE_CLIENT=ON"
+    "-DENABLE_REMOTE_SERVER=ON"
   ];
 
   nativeBuildInputs = [
