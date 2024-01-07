From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] haskell-language-server: fix build with hiedb 0.5
Date: Sun, 07 Jan 2024 16:42:03 +0000
Message-ID: <279413.patch.b3f76d0ef6cf@nixpkgs.nixlore.dev>
In-Reply-To: <279413@nixpkgs.nixlore.dev>
References: <279413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279413/commits/b3f76d0ef6cf89c005a64881060216b1a5c7ea77
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix           | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 223506ab8655..0f9aa9e929b8 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -117,11 +117,19 @@ self: super: {
   hls-test-utils = doJailbreak super.hls-test-utils;
   hls-alternate-number-format-plugin = doJailbreak super.hls-alternate-number-format-plugin;
   hls-cabal-plugin = doJailbreak super.hls-cabal-plugin;
-  hls-call-hierarchy-plugin = doJailbreak super.hls-call-hierarchy-plugin;
   hls-explicit-fixity-plugin = doJailbreak super.hls-explicit-fixity-plugin;
   hls-floskell-plugin = doJailbreak super.hls-floskell-plugin;
   hls-gadt-plugin = doJailbreak super.hls-gadt-plugin;
 
+  hls-call-hierarchy-plugin = appendPatch (pkgs.fetchpatch {
+    url = "https://github.com/haskell/haskell-language-server/pull/3943.patch";
+    relative = "plugins/hls-call-hierarchy-plugin";
+    hash = "sha256-TOIn4/AGQr8o3r6gI6/vQsdWw/UGyO/599X0pCTYJjE=";
+  }) (doJailbreak super.hls-call-hierarchy-plugin);
+
+  # 2024-01-15: allow hiedb 0.5 https://github.com/haskell/haskell-language-server/pull/3943
+  ghcide = doJailbreak super.ghcide;
+
   ###########################################
   ### END HASKELL-LANGUAGE-SERVER SECTION ###
   ###########################################
