From: "Gabriel Fontes" <hi@m7.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] lsd: re-enable tests
Date: Fri, 17 May 2024 18:52:33 +0000
Message-ID: <312505.patch.a188a1f44093@nixpkgs.nixlore.dev>
In-Reply-To: <312505@nixpkgs.nixlore.dev>
References: <312505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312505/commits/a188a1f440934a29de6678651e1374f0bf6d4088
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/lsd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/lsd/default.nix b/pkgs/tools/misc/lsd/default.nix
index f89467af643a..0ee1295443e6 100644
--- a/pkgs/tools/misc/lsd/default.nix
+++ b/pkgs/tools/misc/lsd/default.nix
@@ -8,6 +8,7 @@
 , pandoc
 , testers
 , lsd
+, git
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -45,8 +46,7 @@ rustPlatform.buildRustPackage rec {
       --zsh $releaseDir/build/lsd-*/out/_lsd
   '';
 
-  # Found argument '--test-threads' which wasn't expected, or isn't valid in this context
-  doCheck = false;
+  nativeCheckInputs = [ git ];
 
   passthru.tests.version = testers.testVersion {
     package = lsd;
