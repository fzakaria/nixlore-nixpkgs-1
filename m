From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 67/72] re2c: undo disable tests
Date: Sun, 17 Mar 2024 07:49:04 +0000
Message-ID: <296581.patch.0a48f4d130ae@nixpkgs.nixlore.dev>
In-Reply-To: <296581@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581/commits/0a48f4d130ae49cc8374c3691c4539635e85e659
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/parsing/re2c/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/parsing/re2c/default.nix b/pkgs/development/tools/parsing/re2c/default.nix
index 3a4c3caf3a48..311be4ccdc29 100644
--- a/pkgs/development/tools/parsing/re2c/default.nix
+++ b/pkgs/development/tools/parsing/re2c/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
     python3
   ];
 
-  doCheck = !stdenv.isFreeBSD;  # one test is flaky on FreeBSD. TODO: disable more granularly or fix
+  doCheck = true;
   enableParallelBuilding = true;
 
   preCheck = ''
