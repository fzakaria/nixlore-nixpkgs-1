From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nixpkgs: show definition files in `config` assertion
Date: Fri, 20 Sep 2024 08:45:20 +0000
Message-ID: <343212.patch.6d9dfef94ffd@nixpkgs.nixlore.dev>
In-Reply-To: <343212@nixpkgs.nixlore.dev>
References: <343212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343212/commits/6d9dfef94ffd59a327573eea7bc709a84c44b3d2
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/nixpkgs.nix      | 3 +++
 nixos/modules/misc/nixpkgs/test.nix | 4 ++++
 2 files changed, 7 insertions(+)

diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
index f83ab9e59cf8..4048fd685737 100644
--- a/nixos/modules/misc/nixpkgs.nix
+++ b/nixos/modules/misc/nixpkgs.nix
@@ -387,6 +387,9 @@ in
 
           Current value:
           ${lib.generators.toPretty { multiline = true; } cfg.config}
+
+          Defined in:
+          ${lib.concatMapStringsSep "\n" (file: "  - ${file}") opt.config.files}
         '';
       }
     ];
diff --git a/nixos/modules/misc/nixpkgs/test.nix b/nixos/modules/misc/nixpkgs/test.nix
index a2cb2f834776..e70b7a12e8dd 100644
--- a/nixos/modules/misc/nixpkgs/test.nix
+++ b/nixos/modules/misc/nixpkgs/test.nix
@@ -17,6 +17,7 @@ let
     nixpkgs.buildPlatform = "aarch64-linux";
   };
   externalPkgsWithConfig = {
+    _file = "ext-pkgs-config.nix";
     nixpkgs.pkgs = pkgs;
     nixpkgs.config.allowUnfree = true;
   };
@@ -122,6 +123,9 @@ lib.recurseIntoAttrs {
           {
             allowUnfree = true;
           }
+
+          Defined in:
+            - ext-pkgs-config.nix
         ''];
     assert getErrors {
         nixpkgs.localSystem = pkgs.stdenv.hostPlatform;
