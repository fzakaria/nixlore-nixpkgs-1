From: "harrys522" <hsackman@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] delete unused ssh_key variable
Date: Mon, 05 Aug 2024 04:06:47 +0000
Message-ID: <332392.patch.2aa3c790b4ce@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/2aa3c790b4ce0715aaa11d71dd6b131497af0ca1
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 packages/iso.nix | 2 +-
 xnode.nix        | 1 -
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/packages/iso.nix b/packages/iso.nix
index 9107966341ae..96e99d761e39 100644
--- a/packages/iso.nix
+++ b/packages/iso.nix
@@ -1,4 +1,4 @@
-{ inputs, sshPubKey ? "", xnode, ... }@flakeContext:
+{ inputs, xnode, ... }@flakeContext:
 let
   isoModule = xnode;
 in
diff --git a/xnode.nix b/xnode.nix
index b80c54cbfc85..d01e7f9bc0d5 100644
--- a/xnode.nix
+++ b/xnode.nix
@@ -49,7 +49,6 @@
         "xnode" = {
           isNormalUser = true;
           password = "xnode";
-          #openssh.authorizedKeys.keys = [ sshPubKey ]; # Inject a key from environment or through --args
         };
       };
     };
