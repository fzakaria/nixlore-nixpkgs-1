From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.systems.examples: set `rust.rustcTarget` for ucrtAarch64
Date: Fri, 22 Nov 2024 19:51:10 +0000
Message-ID: <358243.patch.fb6672887bf9@nixpkgs.nixlore.dev>
In-Reply-To: <358243@nixpkgs.nixlore.dev>
References: <358243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358243/commits/fb6672887bf91ac0669f2dc8a290419213cc4595
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes https://github.com/NixOS/nixpkgs/issues/357751

(cherry picked from commit 4d874d59e2a06a255487d3a4ccff5a8e720de440)
---
 lib/systems/examples.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 20f96f0849d1..8433042838dc 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -329,6 +329,7 @@ rec {
   ucrtAarch64 = {
     config = "aarch64-w64-mingw32";
     libc = "ucrt";
+    rust.rustcTarget = "aarch64-pc-windows-gnullvm";
     useLLVM = true;
   };
 
