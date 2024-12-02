From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] zathura: expose version
Date: Mon, 02 Dec 2024 23:20:22 +0000
Message-ID: <361250.patch.7257077fe55f@nixpkgs.nixlore.dev>
In-Reply-To: <361250@nixpkgs.nixlore.dev>
References: <361250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361250/commits/7257077fe55f1fdb42e8beec0138ba7f96c8130f
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/zathura/wrapper.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/zathura/wrapper.nix b/pkgs/applications/misc/zathura/wrapper.nix
index 4290fff26bcf..282034cc6b38 100644
--- a/pkgs/applications/misc/zathura/wrapper.nix
+++ b/pkgs/applications/misc/zathura/wrapper.nix
@@ -18,7 +18,8 @@
   ],
 }:
 symlinkJoin {
-  name = "zathura-with-plugins-${zathura_core.version}";
+  inherit (zathura_core) version;
+  pname = "zathura-with-plugins";
 
   paths =
     with zathura_core;
