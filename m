From: "kiria-moe" <aegisa7280@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] trojan-go: fix
Date: Tue, 01 Apr 2025 10:46:20 +0000
Message-ID: <395140.patch.3ade643fd4a6@nixpkgs.nixlore.dev>
In-Reply-To: <395140@nixpkgs.nixlore.dev>
References: <395140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395140/commits/3ade643fd4a66c0fcce71e3e866e701bca3e83c8
X-GitHub-Login: kiria-moe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trojan-go's all functionalities need to be enabled explicitly.
---
 pkgs/by-name/tr/trojan-go/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/tr/trojan-go/package.nix b/pkgs/by-name/tr/trojan-go/package.nix
index 40087b8834b7..7d75473ce924 100644
--- a/pkgs/by-name/tr/trojan-go/package.nix
+++ b/pkgs/by-name/tr/trojan-go/package.nix
@@ -19,6 +19,15 @@ buildGoModule rec {
 
   vendorHash = "sha256-c6H/8/dmCWasFKVR15U/kty4AzQAqmiL/VLKrPtH+s4=";
 
+  tags = [
+    "api"
+    "client"
+    "server"
+    "forward"
+    "nat"
+    "other"
+  ];
+
   # tests fail due to requiring networking
   doCheck = false;
 
