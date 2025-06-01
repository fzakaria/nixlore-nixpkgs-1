From: "Pim Kunis" <pim@kunis.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] containerd: Fix type of args option
Date: Sun, 01 Jun 2025 20:43:43 +0000
Message-ID: <413029.patch.67f8899ab195@nixpkgs.nixlore.dev>
In-Reply-To: <413029@nixpkgs.nixlore.dev>
References: <413029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413029/commits/67f8899ab1958c9f0df4e8c9371fbbddaebeffe0
X-GitHub-Login: pizzapim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/containerd.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/containerd.nix b/nixos/modules/virtualisation/containerd.nix
index 9e061f851126..2bd54930722d 100644
--- a/nixos/modules/virtualisation/containerd.nix
+++ b/nixos/modules/virtualisation/containerd.nix
@@ -50,7 +50,12 @@ in
     args = lib.mkOption {
       default = { };
       description = "extra args to append to the containerd cmdline";
-      type = attrsOf str;
+      type = attrsOf (oneOf [
+        str
+        int
+        bool
+        (listOf str)
+      ]);
     };
   };
 
