From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixVersions.nix_2_23: init at 2.23.3
Date: Thu, 25 Jul 2024 07:38:48 +0000
Message-ID: <329848.patch.1410fc00f7f4@nixpkgs.nixlore.dev>
In-Reply-To: <329848@nixpkgs.nixlore.dev>
References: <329848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329848/commits/1410fc00f7f4ba3244815a1bc3aab4e1214537b4
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport 2.23.3 to also allow testing of this nix version on stable
nixpkgs. We leave the _latest attribute untouched on purpose to not
cause unexpected breakages. Not backporting the commits directly,
since they also introcuded other unwanted changes.
---
 pkgs/tools/package-management/nix/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 788264067396..cf00d96e4973 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -178,6 +178,12 @@ in lib.makeExtensible (self: ({
     self_attribute_name = "nix_2_22";
   };
 
+  nix_2_23 = common {
+    version = "2.23.3";
+    hash = "sha256-lAoLGVIhRFrfgv7wcyduEkyc83QKrtsfsq4of+WrBeg=";
+    self_attribute_name = "nix_2_23";
+  };
+
   git = (common rec {
     version = "2.24.0";
     suffix = "pre20240709_${lib.substring 0 8 src.rev}";
