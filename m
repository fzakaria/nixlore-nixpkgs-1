From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git-workspace: remove passthru.tests.version
Date: Mon, 09 Dec 2024 10:05:20 +0000
Message-ID: <363519.patch.1a2683987b38@nixpkgs.nixlore.dev>
In-Reply-To: <363519@nixpkgs.nixlore.dev>
References: <363519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363519/commits/1a2683987b3880e543c6703b92e7a03c2624dca1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `--version` argument was removed.

(cherry picked from commit 7996ffc5cf0c790480ae0ae6f69ac18c8a2a324f)
---
 .../version-management/git-workspace/default.nix             | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/applications/version-management/git-workspace/default.nix b/pkgs/applications/version-management/git-workspace/default.nix
index f1f41c18d4fb..36ca542517f9 100644
--- a/pkgs/applications/version-management/git-workspace/default.nix
+++ b/pkgs/applications/version-management/git-workspace/default.nix
@@ -29,10 +29,7 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [ openssl ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv Security ];
 
-  passthru = {
-    updateScript = nix-update-script { };
-    tests.version = testers.testVersion { package = git-workspace; };
-  };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Sync personal and work git repositories from multiple providers";
