From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] azure-cli: minor improvements
Date: Wed, 21 Aug 2024 05:57:12 +0000
Message-ID: <336267.patch.595f30f82482@nixpkgs.nixlore.dev>
In-Reply-To: <336267@nixpkgs.nixlore.dev>
References: <336267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336267/commits/595f30f8248279b51180d58fdbf65eb92acda7a6
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/by-name/az/azure-cli/extensions-manual.nix | 11 ++++-------
 pkgs/by-name/az/azure-cli/package.nix           |  2 +-
 2 files changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index f81e61ea2ec9..1b6bd5effd66 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -66,13 +66,10 @@
     url = "https://azcliprod.blob.core.windows.net/cli-extensions/ssh-${version}-py3-none-any.whl";
     sha256 = "80c98b10d7bf1ce4005b7694aedd05c47355456775ba6125308be65fb0fefc93";
     description = "SSH into Azure VMs using RBAC and AAD OpenSSH Certificates";
-    propagatedBuildInputs = (
-      with python3Packages;
-      [
-        oras
-        oschmod
-      ]
-    );
+    propagatedBuildInputs = with python3Packages; [
+      oras
+      oschmod
+    ];
     meta.maintainers = with lib.maintainers; [ gordon-bp ];
   };
 
diff --git a/pkgs/by-name/az/azure-cli/package.nix b/pkgs/by-name/az/azure-cli/package.nix
index f7f7f8cb0b26..6af667f57673 100644
--- a/pkgs/by-name/az/azure-cli/package.nix
+++ b/pkgs/by-name/az/azure-cli/package.nix
@@ -223,7 +223,7 @@ py.pkgs.toPythonApplication (
     postInstall =
       ''
         substituteInPlace az.completion.sh \
-          --replace register-python-argcomplete ${py.pkgs.argcomplete}/bin/register-python-argcomplete
+          --replace-fail register-python-argcomplete ${py.pkgs.argcomplete}/bin/register-python-argcomplete
         installShellCompletion --bash --name az.bash az.completion.sh
         installShellCompletion --zsh --name _az az.completion.sh
       ''
