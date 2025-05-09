From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/testing: Drop darwin from default hydraPlatforms
Date: Fri, 09 May 2025 14:20:00 +0000
Message-ID: <405599.patch.ee83bfa87901@nixpkgs.nixlore.dev>
In-Reply-To: <405599@nixpkgs.nixlore.dev>
References: <405599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405599/commits/ee83bfa8790131651994d77fc28b10d7f761c8d2
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Litmus test: the following attribute disappears

    nix eval -f pkgs/top-level/release.nix tests.testers.nixosTest-example.x86_64-darwin.outPath
---
 nixos/lib/testing/meta.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/lib/testing/meta.nix b/nixos/lib/testing/meta.nix
index b1c59f325cd9..1e8f37cf9b51 100644
--- a/nixos/lib/testing/meta.nix
+++ b/nixos/lib/testing/meta.nix
@@ -1,6 +1,6 @@
 { lib, ... }:
 let
-  inherit (lib) types mkOption literalExpression;
+  inherit (lib) types mkOption literalMD;
 in
 {
   options = {
@@ -45,8 +45,10 @@ in
             };
             hydraPlatforms = mkOption {
               type = types.listOf types.raw;
-              default = config.platforms;
-              defaultText = literalExpression "meta.platforms";
+              # Ideally this would default to `platforms` again:
+              # default = config.platforms;
+              default = lib.platforms.linux;
+              defaultText = literalMD "`lib.platforms.linux` only, as the `hydra.nixos.org` build farm does not currently support virtualisation on Darwin.";
               description = ''
                 Sets the [`meta.hydraPlatforms`](https://nixos.org/manual/nixpkgs/stable/#var-meta-hydraPlatforms) attribute on the [{option}`test`](#test-opt-test) derivation.
               '';
