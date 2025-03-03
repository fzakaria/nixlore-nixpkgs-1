From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gitlab: fix merge requests pages by running script of vue-demi
Date: Mon, 03 Mar 2025 19:39:13 +0000
Message-ID: <386816.patch.5e4153dfb29f@nixpkgs.nixlore.dev>
In-Reply-To: <386816@nixpkgs.nixlore.dev>
References: <386816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386816/commits/5e4153dfb29fcd104a8041dfeecc094bd0b2792b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/gitlab-org/gitlab/-/issues/522960
(cherry picked from commit 8ba830c8bc1863006834c43c6c0af877d73078ae)
---
 pkgs/applications/version-management/gitlab/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/version-management/gitlab/default.nix b/pkgs/applications/version-management/gitlab/default.nix
index e74b60d0e0df..fc0c34474d4f 100644
--- a/pkgs/applications/version-management/gitlab/default.nix
+++ b/pkgs/applications/version-management/gitlab/default.nix
@@ -200,6 +200,12 @@ let
       patchShebangs node_modules/
       patchShebangs scripts/frontend/
 
+      # TODO: Try to remove --ignore-scripts
+      # Needed for the js dependency pinia to work
+      pushd node_modules/vue-demi
+      yarn run postinstall
+      popd
+
       runHook postConfigure
     '';
 
