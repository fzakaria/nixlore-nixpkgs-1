From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/21] python312Packages.intake: remove code for macOS < 11
Date: Sat, 04 Jan 2025 22:11:02 +0000
Message-ID: <370995.patch.bb3ca4c2e19f@nixpkgs.nixlore.dev>
In-Reply-To: <370995@nixpkgs.nixlore.dev>
References: <370995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370995/commits/bb3ca4c2e19f5796e1a1ca6b4288726ae231b101
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/intake/default.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/intake/default.nix b/pkgs/development/python-modules/intake/default.nix
index f87cfb013e0b..577322a8bc77 100644
--- a/pkgs/development/python-modules/intake/default.nix
+++ b/pkgs/development/python-modules/intake/default.nix
@@ -131,14 +131,7 @@ buildPythonPackage rec {
       # Require deprecated distutils
       "test_which"
       "test_load"
-    ]
-    ++
-      lib.optionals
-        (stdenv.hostPlatform.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinMinVersion "10.13")
-        [
-          # Flaky with older low-res mtime on darwin < 10.13 (#143987)
-          "test_second_load_timestamp"
-        ];
+    ];
 
   pythonImportsCheck = [ "intake" ];
 
