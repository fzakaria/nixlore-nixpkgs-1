From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pythran: omit xsimd on platforms it does not support
Date: Sun, 07 Jan 2024 23:37:49 +0000
Message-ID: <279475.patch.335d4272f67e@nixpkgs.nixlore.dev>
In-Reply-To: <279475@nixpkgs.nixlore.dev>
References: <279475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279475/commits/335d4272f67e289a6cb662f53c481d4de2dce780
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pythran/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pythran/default.nix b/pkgs/development/python-modules/pythran/default.nix
index 2c4095b532f5..964582d4af06 100644
--- a/pkgs/development/python-modules/pythran/default.nix
+++ b/pkgs/development/python-modules/pythran/default.nix
@@ -36,7 +36,7 @@ in buildPythonPackage rec {
   ];
 
   # xsimd: unvendor this header-only C++ lib
-  postPatch = ''
+  postPatch = lib.optionalString (lib.meta.availableOn stdenv.hostPlatform xsimd) ''
     rm -r third_party/xsimd
     ln -s '${lib.getDev xsimd}'/include/xsimd third_party/
   '';
