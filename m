From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] spago: fix build of dep versions with GHC 9.8
Date: Thu, 24 Apr 2025 19:01:31 +0000
Message-ID: <401526.patch.0db5b2cfd42f@nixpkgs.nixlore.dev>
In-Reply-To: <401526@nixpkgs.nixlore.dev>
References: <401526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401526/commits/0db5b2cfd42fab4c05938e66a062eeb91f37dbb5
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 6cf25e6ca3bd..ab3a42259dc0 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1015,7 +1015,8 @@ builtins.intersectAttrs super {
     in
     lib.pipe
       (super.spago.override {
-        versions = self.versions_5_0_5;
+        # base <4.19, text <2.1
+        versions = doJailbreak self.versions_5_0_5;
         fsnotify = self.fsnotify_0_3_0_1;
       })
       [
