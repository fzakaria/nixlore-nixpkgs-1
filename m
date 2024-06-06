From: "Oliver Breitwieser" <oliver@breitwieser.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] azure-cli: propagate build inputs of extensions
Date: Thu, 06 Jun 2024 21:37:25 +0000
Message-ID: <317841.patch.249b0c23b8e5@nixpkgs.nixlore.dev>
In-Reply-To: <317841@nixpkgs.nixlore.dev>
References: <317841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317841/commits/249b0c23b8e5b9daebdce7ce15e390846404e682
X-GitHub-Login: obreitwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Oliver Breitwieser <oliver@breitwieser.eu>
---
 pkgs/tools/admin/azure-cli/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/azure-cli/default.nix b/pkgs/tools/admin/azure-cli/default.nix
index 56377be23ab9..d401801a15ed 100644
--- a/pkgs/tools/admin/azure-cli/default.nix
+++ b/pkgs/tools/admin/azure-cli/default.nix
@@ -233,7 +233,7 @@ py.pkgs.toPythonApplication (py.pkgs.buildAzureCliPackage rec {
     # pip is required to install extensions locally, but it's not needed if
     # we're using the default immutable configuration.
     pip
-  ];
+  ] ++ lib.concatMap (extension: extension.propagatedBuildInputs) withExtensions;
 
   postInstall = ''
     substituteInPlace az.completion.sh \
