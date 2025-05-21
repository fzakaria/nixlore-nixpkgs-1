From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python: make pkg-config a build-time dependency on all platforms
Date: Wed, 21 May 2025 06:53:32 +0000
Message-ID: <409307.patch.f4aee42a3f70@nixpkgs.nixlore.dev>
In-Reply-To: <409307@nixpkgs.nixlore.dev>
References: <409307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409307/commits/f4aee42a3f703c36d5e4514f00df1847c39d8c21
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/cpython/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 9b89cda8bdb3..a8eb0572391a 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -193,7 +193,6 @@ let
   nativeBuildInputs =
     [
       nukeReferences
-      pkg-config
     ]
     ++ optionals (!stdenv.hostPlatform.isDarwin || passthru.pythonAtLeast "3.14") [
       pkg-config
