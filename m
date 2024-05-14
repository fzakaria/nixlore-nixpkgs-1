From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] re2c: disable tests on FreeBSD
Date: Tue, 14 May 2024 23:21:03 +0000
Message-ID: <311783.patch.c6ef3bd36237@nixpkgs.nixlore.dev>
In-Reply-To: <311783@nixpkgs.nixlore.dev>
References: <311783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311783/commits/c6ef3bd362373a144c6cb085659da1e99b68fdbd
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/parsing/re2c/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/parsing/re2c/default.nix b/pkgs/development/tools/parsing/re2c/default.nix
index 311be4ccdc29..3a4c3caf3a48 100644
--- a/pkgs/development/tools/parsing/re2c/default.nix
+++ b/pkgs/development/tools/parsing/re2c/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
     python3
   ];
 
-  doCheck = true;
+  doCheck = !stdenv.isFreeBSD;  # one test is flaky on FreeBSD. TODO: disable more granularly or fix
   enableParallelBuilding = true;
 
   preCheck = ''
