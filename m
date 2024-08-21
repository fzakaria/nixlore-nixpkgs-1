From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-cli: add missing socks dependency
Date: Wed, 21 Aug 2024 08:25:50 +0000
Message-ID: <336288.patch.ed12d2a6313b@nixpkgs.nixlore.dev>
In-Reply-To: <336288@nixpkgs.nixlore.dev>
References: <336288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336288/commits/ed12d2a6313b3c81350921bff014dc53851c3462
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/by-name/az/azure-cli/python-packages.nix | 45 ++++++++++---------
 1 file changed, 24 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/az/azure-cli/python-packages.nix b/pkgs/by-name/az/azure-cli/python-packages.nix
index 7c46ba257210..12281851ee53 100644
--- a/pkgs/by-name/az/azure-cli/python-packages.nix
+++ b/pkgs/by-name/az/azure-cli/python-packages.nix
@@ -42,27 +42,30 @@ let
           ./0001-optional-immutable-configuration-dir.patch
         ];
 
-        propagatedBuildInputs = with self; [
-          argcomplete
-          azure-cli-telemetry
-          azure-common
-          azure-mgmt-core
-          cryptography
-          distro
-          humanfriendly
-          jmespath
-          knack
-          msal-extensions
-          msal
-          msrestazure
-          packaging
-          paramiko
-          pkginfo
-          psutil
-          pyjwt
-          pyopenssl
-          requests
-        ];
+        propagatedBuildInputs =
+          with self;
+          [
+            argcomplete
+            azure-cli-telemetry
+            azure-common
+            azure-mgmt-core
+            cryptography
+            distro
+            humanfriendly
+            jmespath
+            knack
+            msal-extensions
+            msal
+            msrestazure
+            packaging
+            paramiko
+            pkginfo
+            psutil
+            pyjwt
+            pyopenssl
+            requests
+          ]
+          ++ requests.optional-dependencies.socks;
 
         nativeCheckInputs = with self; [ pytest ];
 
