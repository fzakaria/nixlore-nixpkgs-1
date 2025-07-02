From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] gost: add missing ldflags
Date: Wed, 02 Jul 2025 06:32:40 +0000
Message-ID: <421691.patch.0531dc06867c@nixpkgs.nixlore.dev>
In-Reply-To: <421691@nixpkgs.nixlore.dev>
References: <421691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421691/commits/0531dc06867c023eb46c66e20ff38038ead4aa33
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gost/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/go/gost/package.nix b/pkgs/by-name/go/gost/package.nix
index 12bfcb8a9b08..ee924ca79f9a 100644
--- a/pkgs/by-name/go/gost/package.nix
+++ b/pkgs/by-name/go/gost/package.nix
@@ -20,6 +20,12 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-lzyr6Q8yXsuer6dRUlwHEeBewjwGxDslueuvIiZUW70=";
 
+  # Based on ldflags in upstream's .goreleaser.yaml
+  ldflags = [
+    "-s"
+    "-X main.version=v${finalAttrs.version}"
+  ];
+
   __darwinAllowLocalNetworking = true;
 
   # i/o timeout
