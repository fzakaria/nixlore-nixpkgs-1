From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pyfuse3: fix build
Date: Tue, 13 May 2025 17:23:20 +0000
Message-ID: <406802.patch.6ad826908f12@nixpkgs.nixlore.dev>
In-Reply-To: <406802@nixpkgs.nixlore.dev>
References: <406802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406802/commits/6ad826908f1235ea496bdd2a74eab3f6636080fc
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyfuse3/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pyfuse3/default.nix b/pkgs/development/python-modules/pyfuse3/default.nix
index 80788cbc2ac5..186b9fc3abb6 100644
--- a/pkgs/development/python-modules/pyfuse3/default.nix
+++ b/pkgs/development/python-modules/pyfuse3/default.nix
@@ -30,6 +30,7 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace setup.py \
+      --replace-fail "if DEVELOPER_MODE" "if False" \
       --replace-fail "'pkg-config'" "'$(command -v $PKG_CONFIG)'"
   '';
 
