From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] meson: remove conditional `libxcrypt` dependency
Date: Fri, 07 Mar 2025 20:18:29 +0000
Message-ID: <388016.patch.fe9275e3d1c0@nixpkgs.nixlore.dev>
In-Reply-To: <388016@nixpkgs.nixlore.dev>
References: <388016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388016/commits/fe9275e3d1c024192225c699c21d342ceb4b65b2
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We no longer ship Python < 3.9.
---
 pkgs/by-name/me/meson/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
index 8511a3240ef5..6836bf698dab 100644
--- a/pkgs/by-name/me/meson/package.nix
+++ b/pkgs/by-name/me/meson/package.nix
@@ -7,7 +7,6 @@
   darwin,
   libblocksruntime,
   llvmPackages,
-  libxcrypt,
   ninja,
   pkg-config,
   python3,
@@ -78,10 +77,6 @@ python3.pkgs.buildPythonApplication rec {
     ./007-freebsd-pkgconfig-path.patch
   ];
 
-  buildInputs = lib.optionals (python3.pythonOlder "3.9") [
-    libxcrypt
-  ];
-
   nativeBuildInputs = [ installShellFiles ];
 
   nativeCheckInputs = [
