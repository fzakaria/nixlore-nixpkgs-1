From: =?utf-8?q?Jan_van_Br=C3=BCgge?= <supermanitu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audible-cli: Specify version regex
Date: Wed, 09 Oct 2024 12:17:06 +0000
Message-ID: <347470.patch.bab8ba019fe9@nixpkgs.nixlore.dev>
In-Reply-To: <347470@nixpkgs.nixlore.dev>
References: <347470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347470/commits/bab8ba019fe98cf6632f2bb9b70ea95c2e65eb5a
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise r-ryantm keeps opening PRs for beta versions, like https://github.com/NixOS/nixpkgs/pull/347057
---
 pkgs/by-name/au/audible-cli/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/audible-cli/package.nix b/pkgs/by-name/au/audible-cli/package.nix
index b0026fef4641..682be8b6c270 100644
--- a/pkgs/by-name/au/audible-cli/package.nix
+++ b/pkgs/by-name/au/audible-cli/package.nix
@@ -51,7 +51,9 @@ python3Packages.buildPythonApplication rec {
     "audible_cli"
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex" "[0-9.]+" ];
+  };
 
   meta = with lib; {
     description = "Command line interface for audible package. With the cli you can download your Audible books, cover, chapter files";
