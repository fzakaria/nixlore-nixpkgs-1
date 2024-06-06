From: "Oliver Breitwieser" <oliver.breitwieser@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fix: propagate build inputs of extensions
Date: Thu, 06 Jun 2024 21:16:44 +0000
Message-ID: <317833.patch.aa41dc3bc7a7@nixpkgs.nixlore.dev>
In-Reply-To: <317833@nixpkgs.nixlore.dev>
References: <317833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317833/commits/aa41dc3bc7a7bc304b9fbc9a53a56afdae537b7a
X-GitHub-Login: obreitwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/azure-cli/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/azure-cli/default.nix b/pkgs/tools/admin/azure-cli/default.nix
index 03cf8941e2be..fb6449fa754a 100644
--- a/pkgs/tools/admin/azure-cli/default.nix
+++ b/pkgs/tools/admin/azure-cli/default.nix
@@ -245,7 +245,8 @@ py.pkgs.toPythonApplication (
         # pip is required to install extensions locally, but it's not needed if
         # we're using the default immutable configuration.
         pip
-      ];
+      ]
+      ++ lib.concatMap (extension: extension.propagatedBuildInputs) withExtensions;
 
     postInstall =
       ''
