From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ecapture: add passthru.updateScript
Date: Fri, 25 Oct 2024 13:59:22 +0000
Message-ID: <351179.patch.426ecabdbeee@nixpkgs.nixlore.dev>
In-Reply-To: <351179@nixpkgs.nixlore.dev>
References: <351179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351179/commits/426ecabdbeee5c59ef831075e1b80da11654b191
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ec/ecapture/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ec/ecapture/package.nix b/pkgs/by-name/ec/ecapture/package.nix
index 25150c2e4310..57df569b7c65 100644
--- a/pkgs/by-name/ec/ecapture/package.nix
+++ b/pkgs/by-name/ec/ecapture/package.nix
@@ -16,6 +16,7 @@
   mariadb,
   openssl,
   bash,
+  nix-update-script,
 }:
 
 buildGoModule rec {
@@ -103,6 +104,8 @@ buildGoModule rec {
 
   vendorHash = "sha256-j5AXZqup0nPUlGWvb4PCLKJFoQx/c4I3PxZB99TTTWA=";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Capture SSL/TLS text content without CA certificate Using eBPF";
     changelog = "https://github.com/gojue/ecapture/releases/tag/v${version}";
