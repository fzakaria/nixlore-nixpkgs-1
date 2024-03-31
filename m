From: "binarycat" <binarycat@envs.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] top-level: support nix flake check without --impure
Date: Sun, 31 Mar 2024 21:39:24 +0000
Message-ID: <300558.patch.a64d453558d3@nixpkgs.nixlore.dev>
In-Reply-To: <300558@nixpkgs.nixlore.dev>
References: <300558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300558/commits/a64d453558d3ceeec76f1b529d3f0c02ed16b1a5
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

turns out builtins.currentSystem was the only impure thing we were using.
---
 flake.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/flake.nix b/flake.nix
index d920d5d0ddda..205069ce4ba8 100644
--- a/flake.nix
+++ b/flake.nix
@@ -5,8 +5,14 @@
 
   outputs = { self }:
     let
+      # only used by checks and htmlDocs, which assume x86_64-linux.
+      # manually specifying it here allows `nix flake check` to be
+      # run without --impure
       jobs = import ./pkgs/top-level/release.nix {
         nixpkgs = self;
+        nixpkgsArgs = {
+          system = "x86_64-linux";
+        };
       };
 
       libVersionInfoOverlay = import ./lib/flake-version-info.nix self;
