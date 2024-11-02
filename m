From: =?utf-8?q?Andr=C3=A9_Vitor_de_Lima_Matos?= <andre.vmatos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgadmin4: fix service start issue
Date: Sat, 02 Nov 2024 11:21:56 +0000
Message-ID: <353092.patch.4a1d5d1e4e94@nixpkgs.nixlore.dev>
In-Reply-To: <353092@nixpkgs.nixlore.dev>
References: <353092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353092/commits/4a1d5d1e4e94a6f074767f7ac83a91a5b5c27565
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd service unit currently fails with requiring `pkg_resources` to
be available
---
 pkgs/tools/admin/pgadmin/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
index 4047c572fb80..57300e9798a3 100644
--- a/pkgs/tools/admin/pgadmin/default.nix
+++ b/pkgs/tools/admin/pgadmin/default.nix
@@ -205,6 +205,7 @@ pythonPackages.buildPythonApplication rec {
     rich
     jsonformatter
     libgravatar
+    setuptools
   ];
 
   passthru.tests = {
