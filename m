From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] azure-cli: only alias removed extensions if allowed
Date: Wed, 02 Oct 2024 14:48:27 +0000
Message-ID: <345945.patch.717817b4a65c@nixpkgs.nixlore.dev>
In-Reply-To: <345945@nixpkgs.nixlore.dev>
References: <345945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345945/commits/717817b4a65c666f42661aa8d5421bdca0268579
X-GitHub-Login: jmatsushita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/by-name/az/azure-cli/extensions-manual.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index 849a9cdb0b64..e1b5b2bf8b8a 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -3,6 +3,7 @@
 # Checkout ./README.md for more information.
 
 {
+  config,
   lib,
   mkAzExtension,
   mycli,
@@ -83,6 +84,8 @@
     meta.maintainers = with lib.maintainers; [ katexochen ];
   };
 
+}
+// lib.optionalAttrs config.allowAliases {
   # Removed extensions
   blockchain = throw "The 'blockchain' extension for azure-cli was deprecated upstream"; # Added 2024-04-26
   vm-repair = throw "The 'vm-repair' extension for azure-cli was deprecated upstream"; # Added 2024-08-06
