From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] linux/common-config: don't set DEVKMEM on aarch64
Date: Tue, 17 Dec 2024 21:40:13 +0000
Message-ID: <366004.patch.9c322b309b1c@nixpkgs.nixlore.dev>
In-Reply-To: <366004@nixpkgs.nixlore.dev>
References: <366004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366004/commits/9c322b309b1c4913e12c0fb40ef62ae93c38816e
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The option never existed on aarch64.
---
 pkgs/os-specific/linux/kernel/common-config.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 4706933cda91..70c4f89a78e1 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -754,7 +754,7 @@ let
         # This does not have any effect if a program does not support it
         SECURITY_LANDLOCK = whenAtLeast "5.13" yes;
 
-        DEVKMEM = whenOlder "5.13" no; # Disable /dev/kmem
+        DEVKMEM = lib.mkIf (!stdenv.hostPlatform.isAarch64) (whenOlder "5.13" no); # Disable /dev/kmem
 
         USER_NS = yes; # Support for user namespaces
 
