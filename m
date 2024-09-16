From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos-install-tools: make nixos-install/enter overridable
Date: Mon, 16 Sep 2024 14:47:39 +0000
Message-ID: <342320.patch.fd81e768a722@nixpkgs.nixlore.dev>
In-Reply-To: <342320@nixpkgs.nixlore.dev>
References: <342320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342320/commits/fd81e768a72290bc0b8a65ec9c81b053da0cbca7
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/nix/nixos-install-tools/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/nix/nixos-install-tools/default.nix b/pkgs/tools/nix/nixos-install-tools/default.nix
index 6e98df7890a5..cef57884ab6f 100644
--- a/pkgs/tools/nix/nixos-install-tools/default.nix
+++ b/pkgs/tools/nix/nixos-install-tools/default.nix
@@ -6,6 +6,8 @@
   # TODO: replace indirect self-reference by proper self-reference
   #       https://github.com/NixOS/nixpkgs/pull/119942
   nixos-install-tools,
+  nixos-install,
+  nixos-enter,
   runCommand,
   nixosTests,
   binlore,
@@ -18,9 +20,8 @@ in
   name = "nixos-install-tools-${version}";
   paths = lib.attrValues {
     # See nixos/modules/installer/tools/tools.nix
-    inherit (config.system.build)
-      nixos-install nixos-generate-config nixos-enter;
-
+    inherit (config.system.build) nixos-generate-config;
+    inherit nixos-install nixos-enter;
     inherit (config.system.build.manual) nixos-configuration-reference-manpage;
   };
 
