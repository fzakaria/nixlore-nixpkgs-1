From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulumi-bin: disable build on hydra
Date: Thu, 22 Aug 2024 02:16:15 +0000
Message-ID: <336444.patch.239a4209d7aa@nixpkgs.nixlore.dev>
In-Reply-To: <336444@nixpkgs.nixlore.dev>
References: <336444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336444/commits/239a4209d7aa8db5a5c08559d692a4ed3f43d1ce
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/pulumi-bin/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/admin/pulumi-bin/default.nix b/pkgs/tools/admin/pulumi-bin/default.nix
index 2515af2bacbb..25351db6fd3f 100644
--- a/pkgs/tools/admin/pulumi-bin/default.nix
+++ b/pkgs/tools/admin/pulumi-bin/default.nix
@@ -38,5 +38,6 @@ in stdenv.mkDerivation {
       jlesquembre
       cpcloud
     ];
+    hydraPlatforms = [ ]; # Hydra fails with "Output limit exceeded"
   };
 }
