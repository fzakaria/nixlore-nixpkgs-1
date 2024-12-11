From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab: increase node heap size limit
Date: Wed, 11 Dec 2024 12:01:34 +0000
Message-ID: <364204.patch.4a0d9dc505f5@nixpkgs.nixlore.dev>
In-Reply-To: <364204@nixpkgs.nixlore.dev>
References: <364204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364204/commits/4a0d9dc505f510aa305d42c72328268c4c14ea03
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this change gitlab-ee's gitlab-assets fails to build with
JavaScript heap out of memory.

GitLab's own CI uses different limits between 5 to 10GBs, but 8GBs for
asset builds. (see https://gitlab.com/gitlab-org/gitlab/-/blob/master/lib/tasks/gitlab/assets.rake#L130)

(cherry picked from commit cb68aacc006d4518ebba989b9dc25fc6c7b4ec15)
---
 pkgs/applications/version-management/gitlab/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/version-management/gitlab/default.nix b/pkgs/applications/version-management/gitlab/default.nix
index f1cf80ead01e..bf9353f5d15a 100644
--- a/pkgs/applications/version-management/gitlab/default.nix
+++ b/pkgs/applications/version-management/gitlab/default.nix
@@ -174,6 +174,7 @@ let
     FOSS_ONLY = !gitlabEnterprise;
 
     SKIP_YARN_INSTALL = 1;
+    NODE_OPTIONS = "--max-old-space-size=8192";
 
     configurePhase = ''
       runHook preConfigure
