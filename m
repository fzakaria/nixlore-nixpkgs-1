From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] ansible-doctor: fix build by removing outdated rm
Date: Mon, 10 Feb 2025 14:15:49 +0000
Message-ID: <380908.patch.30d200056dcc@nixpkgs.nixlore.dev>
In-Reply-To: <380908@nixpkgs.nixlore.dev>
References: <380908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380908/commits/30d200056dccc0164f9420efe715b3f347527d6a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/ansible/doctor.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/tools/admin/ansible/doctor.nix b/pkgs/tools/admin/ansible/doctor.nix
index 31468f7e9ffa..7f73118ba3db 100644
--- a/pkgs/tools/admin/ansible/doctor.nix
+++ b/pkgs/tools/admin/ansible/doctor.nix
@@ -46,10 +46,6 @@ python3.pkgs.buildPythonApplication rec {
     ruamel-yaml
   ];
 
-  postInstall = ''
-    rm $out/lib/python*/site-packages/LICENSE
-  '';
-
   # Module has no tests
   doCheck = false;
 
