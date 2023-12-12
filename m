From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] haskellPackages: leave package default process environment variables overridable
Date: Tue, 12 Dec 2023 12:17:02 +0000
Message-ID: <273757.patch.e03c0ecf1757@nixpkgs.nixlore.dev>
In-Reply-To: <273757@nixpkgs.nixlore.dev>
References: <273757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273757/commits/e03c0ecf1757d188404b84026eab220bb5a713dc
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/with-packages-wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
index ceaef3b4c91b..481c35dfeb97 100644
--- a/pkgs/development/haskell-modules/with-packages-wrapper.nix
+++ b/pkgs/development/haskell-modules/with-packages-wrapper.nix
@@ -109,7 +109,7 @@ symlinkJoin {
             ''--set NODE_PATH "${ghc.socket-io}/lib/node_modules"''
           } \
           ${lib.concatMapStringsSep " "
-            (entry: ''--set "${entry.key}" "${entry.value}"'')
+            (entry: ''--set-default "${entry.key}" "${entry.value}"'')
             shellEnv
           } \
           ${lib.optionalString useLLVM ''--prefix "PATH" ":" "${llvm}"''}
