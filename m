From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3{11,12}Packages.pdm-backend: set Git `user.name` for tests
Date: Thu, 03 Oct 2024 19:05:02 +0000
Message-ID: <346225.patch.3d69d78a6cc6@nixpkgs.nixlore.dev>
In-Reply-To: <346225@nixpkgs.nixlore.dev>
References: <346225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346225/commits/3d69d78a6cc6be214fcafa2985c8bff12ba764da
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least one Hydra Darwin builder has an empty real name field for
at least one Nix build user, which causes Git to infer an empty
`user.name` and break.
---
 pkgs/development/python-modules/pdm-backend/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pdm-backend/default.nix b/pkgs/development/python-modules/pdm-backend/default.nix
index 64ad22dd1651..536b8a98a296 100644
--- a/pkgs/development/python-modules/pdm-backend/default.nix
+++ b/pkgs/development/python-modules/pdm-backend/default.nix
@@ -46,6 +46,7 @@ buildPythonPackage rec {
 
     # tests require a configured git identity
     export HOME=$TMPDIR
+    git config --global user.name nixbld
     git config --global user.email nixbld@localhost
   '';
 
