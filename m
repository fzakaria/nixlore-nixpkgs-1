From: "wheatfox" <wheatfox17@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rt-tests: add cross compilation support
Date: Wed, 23 Apr 2025 04:22:34 +0000
Message-ID: <401020.patch.4387e23ef357@nixpkgs.nixlore.dev>
In-Reply-To: <401020@nixpkgs.nixlore.dev>
References: <401020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401020/commits/4387e23ef357ffa0c2221db9b64fb32428e21445
X-GitHub-Login: enkerewpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rt-tests/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/rt/rt-tests/package.nix b/pkgs/by-name/rt/rt-tests/package.nix
index 692763c6d74a..c8f430119cc6 100644
--- a/pkgs/by-name/rt/rt-tests/package.nix
+++ b/pkgs/by-name/rt/rt-tests/package.nix
@@ -26,6 +26,8 @@ stdenv.mkDerivation rec {
     "prefix=$(out)"
     "DESTDIR="
     "PYLIB=$(out)/${python3.sitePackages}"
+    "CC=${stdenv.cc.targetPrefix}cc"
+    "AR=${stdenv.cc.bintools.targetPrefix}ar"
   ];
 
   postInstall = ''
