From: "Matthieu Coudron" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages.gitsigns-nvim: enable tests
Date: Wed, 12 Jun 2024 21:58:44 +0000
Message-ID: <319396.patch.102303ebd720@nixpkgs.nixlore.dev>
In-Reply-To: <319396@nixpkgs.nixlore.dev>
References: <319396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319396/commits/102303ebd7202869f13254531c3786ec2cc210da
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

enable tests on haskell-tools

post-rebase
---
 pkgs/development/lua-modules/overrides.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 60095997cade..e910b6a8fc15 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -161,6 +161,18 @@ in
     '';
   });
 
+  gitsigns-nvim = prev.gitsigns-nvim.overrideAttrs {
+    doCheck = true;
+    # We shall skip the official testsuite that relies on nvim-test and call busted ourselves
+    # https://github.com/lewis6991/gitsigns.nvim/blob/main/Makefile#L25C1-L27C23
+    # TODO need busted
+    checkPhase = ''
+      runHook preCheck
+      make test
+      runHook postCheck
+    '';
+  };
+
   http = prev.http.overrideAttrs (oa: {
     patches = [
       (fetchpatch {
