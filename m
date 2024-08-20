From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/qgroundcontrol: Add cfg.package option
Date: Tue, 20 Aug 2024 22:35:38 +0000
Message-ID: <336183.patch.765c9bf44e30@nixpkgs.nixlore.dev>
In-Reply-To: <336183@nixpkgs.nixlore.dev>
References: <336183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336183/commits/765c9bf44e30f623996de3bedfe3cf2495f2707f
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/qgroundcontrol.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/programs/qgroundcontrol.nix b/nixos/modules/programs/qgroundcontrol.nix
index 4534d79f25dd..8a42d070b64f 100644
--- a/nixos/modules/programs/qgroundcontrol.nix
+++ b/nixos/modules/programs/qgroundcontrol.nix
@@ -40,13 +40,8 @@ in
       '';
     };
 
-    # Security wrapper
-    security.wrappers.qgroundcontrol = {
-      source = lib.getExe cfg.package;
-      owner = "root"; # Sensible default; not setuid so this is not a security risk
-      group = "tty";
-      setgid = true;
-    };
+    # Add to systemPackages for desktop entry file
+    environment.systemPackages = [ cfg.package ];
   };
 
   meta.maintainers = pkgs.qgroundcontrol.meta.maintainers;
