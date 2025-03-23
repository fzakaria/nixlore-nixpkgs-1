From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.asyncpg: disable a test broken by python
Date: Sun, 23 Mar 2025 16:08:57 +0000
Message-ID: <392430.patch.6da63280dff0@nixpkgs.nixlore.dev>
In-Reply-To: <392430@nixpkgs.nixlore.dev>
References: <392430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392430/commits/6da63280dff06cd4928614a210faeb1daaaa8aeb
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/291045308/nixlog/1/tail
Looks like triggered by 06aecd366c674fa29b44b867f69108a2b29001d8
but curiously on nixpkgs master we do not suffer from the issue.

(cherry picked from commit 2b588bf4805be39c836cd56095ebd65a158e8465)
---
 pkgs/development/python-modules/asyncpg/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/asyncpg/default.nix b/pkgs/development/python-modules/asyncpg/default.nix
index bc993bda0d59..43bb127b6328 100644
--- a/pkgs/development/python-modules/asyncpg/default.nix
+++ b/pkgs/development/python-modules/asyncpg/default.nix
@@ -42,6 +42,9 @@ buildPythonPackage rec {
     rm -rf asyncpg/
   '';
 
+  # https://github.com/MagicStack/asyncpg/issues/1236
+  disabledTests = [ "test_connect_params" ];
+
   pythonImportsCheck = [ "asyncpg" ];
 
   meta = with lib; {
