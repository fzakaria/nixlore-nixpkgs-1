From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mk-python-derivation: passthru `disabled`
Date: Fri, 19 Jul 2024 12:16:15 +0000
Message-ID: <328421.patch.8fd082ed7f78@nixpkgs.nixlore.dev>
In-Reply-To: <328421@nixpkgs.nixlore.dev>
References: <328421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328421/commits/8fd082ed7f78ed9f64b2cc0b3e6facdfdc685209
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enables outside testing of whether a package is supported for the current interpreter
---
 .../development/interpreters/python/mk-python-derivation.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 2287cec672bc..24791a6c41ea 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -397,7 +397,10 @@ let
         outputs = outputs ++ optional withDistOutput "dist";
 
         passthru =
-          attrs.passthru or { }
+          {
+            inherit disabled;
+          }
+          // attrs.passthru or { }
           // {
             updateScript =
               let
