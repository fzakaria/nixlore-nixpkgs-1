From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages.fzf-lua: fix flaky test
Date: Sun, 23 Mar 2025 00:09:18 +0000
Message-ID: <392232.patch.d6c5cc578549@nixpkgs.nixlore.dev>
In-Reply-To: <392232@nixpkgs.nixlore.dev>
References: <392232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392232/commits/d6c5cc5785490a49036c3049e5efe4e805bceb63
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/overrides.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 68ca4ed97f85..b6c122ad5793 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -159,6 +159,15 @@ in
   });
 
   fzf-lua = prev.fzf-lua.overrideAttrs {
+    patches = [
+      # https://github.com/ibhagwan/fzf-lua/pull/1914
+      (fetchpatch {
+        name = "fix-flaky-test.patch"; # Not a fix for Darwin
+        url = "https://github.com/midchildan/fzf-lua/commit/97328ccb7674ec3031b33c1fee616c93f4d1cd08.patch";
+        hash = "sha256-4mCub9k1LeSvJUL94uaFW/pbYSZTFQQrFpvEwIFlRAs=";
+      })
+    ];
+
     # FIXME: Darwin flaky tests
     # address already in use on second test run
     # Previewer transient failure
