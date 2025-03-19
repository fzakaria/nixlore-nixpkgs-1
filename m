From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] orthanc: remove warnings when building
Date: Wed, 19 Mar 2025 19:36:04 +0000
Message-ID: <391361.patch.654e9b1e3913@nixpkgs.nixlore.dev>
In-Reply-To: <391361@nixpkgs.nixlore.dev>
References: <391361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391361/commits/654e9b1e3913c2187f0ae5e63e797d528653209e
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orthanc/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/or/orthanc/package.nix b/pkgs/by-name/or/orthanc/package.nix
index 8865b8815c5c..32e252a470fd 100644
--- a/pkgs/by-name/or/orthanc/package.nix
+++ b/pkgs/by-name/or/orthanc/package.nix
@@ -104,6 +104,9 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "USE_SYSTEM_ZLIB" true)
   ];
 
+  # Remove warnings during the build
+  env.NIX_CFLAGS_COMPILE = "-Wno-builtin-macro-redefined";
+
   postInstall = ''
     mkdir -p $doc/share/doc/orthanc
     cp -r $src/OrthancServer/Resources/Samples $doc/share/doc/orthanc/Samples
