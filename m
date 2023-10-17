From: "Greg Pfeil" <greg@technomadic.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Expose some additional nixosModules
Date: Tue, 17 Oct 2023 15:13:27 +0000
Message-ID: <261660.patch.a9aec83148d3@nixpkgs.nixlore.dev>
In-Reply-To: <261660@nixpkgs.nixlore.dev>
References: <261660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261660/commits/a9aec83148d3a583d4d0c97ca59e47c84c4da956
X-GitHub-Login: sellout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are “general” modules that provide options without config and are already
relied on by other projects (such as home-manager). Exposing them this way makes
them an explicit part of the nixpkgs flake interface and can allow other
projects to use, e.g.,

    nixpkgs.nixosModules.assertions

rather than something like

    (pkgs.path + "/nixos/modules/misc/assertions.nix")

which is bad not only because it treats the directory structure of nixpkgs as an
interface, but also because it shouldn’t be necessary to have `pkgs` at the
point modules are loaded (as opposed to when they are applied).
---
 flake.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/flake.nix b/flake.nix
index fa00bffcdf92..8716fd16b4e3 100644
--- a/flake.nix
+++ b/flake.nix
@@ -56,6 +56,9 @@
       legacyPackages = forAllSystems (system: import ./. { inherit system; });
 
       nixosModules = {
+        assertions = ./nixos/modules/misc/assertions.nix;
+        lib = ./nixos/modules/misc/lib.nix;
+        meta = ./nixos/modules/misc/meta.nix;
         notDetected = ./nixos/modules/installer/scan/not-detected.nix;
 
         /*
