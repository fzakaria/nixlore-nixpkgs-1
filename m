From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/testing: enable ssh backdoor by default if debug hook is enabled
Date: Thu, 03 Jul 2025 12:04:32 +0000
Message-ID: <422066.patch.b4b72182545f@nixpkgs.nixlore.dev>
In-Reply-To: <422066@nixpkgs.nixlore.dev>
References: <422066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422066/commits/b4b72182545ffc75a041275db17e84f356c9b02e
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You usually want both, so it makes sense to have the former imply the
latter. If this is not desired, it can still be modified within a test.
---
 nixos/lib/testing/nodes.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
index 15bcc464f481..1f562a5f4f26 100644
--- a/nixos/lib/testing/nodes.nix
+++ b/nixos/lib/testing/nodes.nix
@@ -84,7 +84,8 @@ in
   options = {
     sshBackdoor = {
       enable = mkOption {
-        default = false;
+        default = config.enableDebugHook;
+        defaultText = lib.literalExpression "config.enableDebugHook";
         type = types.bool;
         description = "Whether to turn on the VSOCK-based access to all VMs. This provides an unauthenticated access intended for debugging.";
       };
