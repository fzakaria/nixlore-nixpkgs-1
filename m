From: "Emmanuel Alap" <15620712+ealap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushell: Set NU_TEST_LOCALE_OVERRIDE to standardize locale used in test
Date: Thu, 03 Jul 2025 20:24:19 +0000
Message-ID: <422200.patch.59ce63437d2e@nixpkgs.nixlore.dev>
In-Reply-To: <422200@nixpkgs.nixlore.dev>
References: <422200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422200/commits/59ce63437d2e83f270433305ecf32ff42c029187
X-GitHub-Login: ealap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some tests are locale-specific expecting to compare string output in en_US.utf8,
which causes failure on systems with different locale values.

Signed-off-by: Emmanuel Alap <15620712+ealap@users.noreply.github.com>
---
 pkgs/shells/nushell/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/shells/nushell/default.nix b/pkgs/shells/nushell/default.nix
index 3f92cc4224fb..57e8a730bd65 100644
--- a/pkgs/shells/nushell/default.nix
+++ b/pkgs/shells/nushell/default.nix
@@ -56,6 +56,10 @@ rustPlatform.buildRustPackage {
   buildNoDefaultFeatures = !withDefaultFeatures;
   buildFeatures = additionalFeatures [ ];
 
+  preCheck = ''
+    export NU_TEST_LOCALE_OVERRIDE="en_US.UTF-8"
+  '';
+
   checkPhase = ''
     runHook preCheck
     (
