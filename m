From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/21] nixosTest: Make similar to previous implementation again
Date: Sat, 20 Jan 2024 19:31:22 +0000
Message-ID: <282401.patch.5da6236a6db8@nixpkgs.nixlore.dev>
In-Reply-To: <282401@nixpkgs.nixlore.dev>
References: <282401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282401/commits/5da6236a6db86f35f6cfc877732611040f9b64de
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd considered suggesting to add a conditional here, but that would
create VM-host-dependent portability issues for no good reason.
---
 pkgs/build-support/testers/default.nix | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
index 9471d6a083aa..da537a0f915b 100644
--- a/pkgs/build-support/testers/default.nix
+++ b/pkgs/build-support/testers/default.nix
@@ -123,18 +123,12 @@
           inherit pkgs;
           extraConfigurations = [(
             { lib, ... }: {
-              # Carefully note that we intentionally don't do this:
-              #
-              # config.nixpkgs.pkgs = lib.mkDefault pkgs;
-              #
-              # … because we want to to be able to reinstantiate `nixpkgs.pkgs`
-              # with the (possibly different) `nixpkgs.system` specified in
-              # `./nixos/lib/testing/nodes.nix`.  This means that only package
-              # overrides specified in the `overlays` or
-              # `config.packageOverrides` arguments to Nixpkgs will be passed
-              # through to `nixpkgs.pkgs`.
-              config.nixpkgs.overlays = lib.mkDefault pkgs.overlays;
-              config.nixpkgs.config = lib.mkDefault pkgs.config;
+              config.nixpkgs.pkgs = lib.mkDefault (
+                import pkgs.path {
+                  inherit (pkgs) config overlays;
+                  system = stdenv.hostPlatform.parsed.cpu.name + "-linux";
+                }
+              );
             }
           )];
         });
