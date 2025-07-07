From: "Nicholas Sielicki" <nix@opensource.nslick.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/malloc: add rpmalloc backend
Date: Mon, 07 Jul 2025 02:47:59 +0000
Message-ID: <423081.patch.0e77ac1c5320@nixpkgs.nixlore.dev>
In-Reply-To: <423081@nixpkgs.nixlore.dev>
References: <423081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423081/commits/0e77ac1c53202fa305c59d2109c0fbffb5c9a5be
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Nicholas Sielicki <nix@opensource.nslick.com>
---
 nixos/modules/config/malloc.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/config/malloc.nix b/nixos/modules/config/malloc.nix
index dfcc6c8159e5..a6ed98299c5a 100644
--- a/nixos/modules/config/malloc.nix
+++ b/nixos/modules/config/malloc.nix
@@ -68,6 +68,14 @@ let
         vulnerabilities.
       '';
     };
+
+    rpmalloc = {
+      libPath = "${pkgs.rpmalloc}/lib/libmimallocwrap.so";
+      description = ''
+        Public domain cross platform lock free thread caching 16-byte
+        aligned memory allocator implemented in C."
+      '';
+    };
   };
 
   providerConf = providers.${cfg.provider};
