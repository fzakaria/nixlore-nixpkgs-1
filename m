From: "Shahar \"Dawn\" Or" <mightyiampresence@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix: add nix.settings.extra-system-features
Date: Mon, 17 Feb 2025 07:30:52 +0000
Message-ID: <382766.patch.bd8f8d4ee325@nixpkgs.nixlore.dev>
In-Reply-To: <382766@nixpkgs.nixlore.dev>
References: <382766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382766/commits/bd8f8d4ee3252ff12efaf110febe116ebc642851
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Thaigersprint/thaigersprint-2025/issues/1

Co-authored-by: Jeremy Fleischman <jeremyfleischman@gmail.com>
---
 nixos/modules/config/nix.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/nix.nix b/nixos/modules/config/nix.nix
index e1c347242878..2a7fb02c4694 100644
--- a/nixos/modules/config/nix.nix
+++ b/nixos/modules/config/nix.nix
@@ -333,7 +333,15 @@ in
               description = ''
                 The set of features supported by the machine. Derivations
                 can express dependencies on system features through the
-                `requiredSystemFeatures` attribute.
+                `requiredSystemFeatures` attribute. Also see {option}`nix.settings.extra-system-features`.
+              '';
+            };
+
+            extra-system-features = mkOption {
+              type = types.listOf types.str;
+              default = [];
+              description = ''
+                Extra features on top of {option}`nix.settings.system-features`.
               '';
             };
 
