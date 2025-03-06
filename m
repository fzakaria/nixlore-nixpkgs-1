From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pmbootstrap: disable test that would reach the Internet
Date: Thu, 06 Mar 2025 13:29:52 +0000
Message-ID: <387591.patch.17fc9b9d6c37@nixpkgs.nixlore.dev>
In-Reply-To: <387591@nixpkgs.nixlore.dev>
References: <387591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387591/commits/17fc9b9d6c379146adfdd49f9d088e5ac405b619
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/by-name/pm/pmbootstrap/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pm/pmbootstrap/package.nix b/pkgs/by-name/pm/pmbootstrap/package.nix
index 602c583942dc..b8e20a96327f 100644
--- a/pkgs/by-name/pm/pmbootstrap/package.nix
+++ b/pkgs/by-name/pm/pmbootstrap/package.nix
@@ -54,6 +54,7 @@ python3Packages.buildPythonApplication rec {
   # skip impure tests
   disabledTests = [
     "test_pkgrepo_pmaports"
+    "test_random_valid_deviceinfos"
   ];
 
   versionCheckProgramArg = "--version";
