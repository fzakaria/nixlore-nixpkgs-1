From: "eleanor-k" <me@eleanorkelley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/k3b: allow package override, default to Qt6
Date: Mon, 02 Dec 2024 01:36:54 +0000
Message-ID: <360934.patch.c4975156e8f0@nixpkgs.nixlore.dev>
In-Reply-To: <360934@nixpkgs.nixlore.dev>
References: <360934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360934/commits/c4975156e8f0a394118a3a5043a8d4c60b8632a4
X-GitHub-Login: eleanor-k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoids #348919
---
 nixos/modules/programs/k3b.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/k3b.nix b/nixos/modules/programs/k3b.nix
index 4bd3edf8d734..bad735cbc66e 100644
--- a/nixos/modules/programs/k3b.nix
+++ b/nixos/modules/programs/k3b.nix
@@ -17,13 +17,24 @@
         `/run/wrappers/bin` in the "Setup External Programs" menu.
       '';
     };
+
+    package = lib.mkOption {
+      type = lib.types.package;
+      default = pkgs.kdePackages.k3b;
+      description = "k3b package to use";
+      defaultText = lib.literalExpression "pkgs.kdePackages.k3b";
+      relatedPackages = [
+        "kdePackages.k3b"
+        "libsForQt5.k3b"
+      ];
+    };
   };
 
   # implementation
   config = lib.mkIf config.programs.k3b.enable {
 
     environment.systemPackages = with pkgs; [
-      k3b
+      config.programs.k3b.package
       dvdplusrwtools
       cdrdao
       cdrtools
