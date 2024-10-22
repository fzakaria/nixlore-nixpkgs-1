From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gitlab: Add gitlab-rails and gitlab-rake to packages
Date: Tue, 22 Oct 2024 08:59:37 +0000
Message-ID: <350433.patch.f12dbbf5310d@nixpkgs.nixlore.dev>
In-Reply-To: <350433@nixpkgs.nixlore.dev>
References: <350433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350433/commits/f12dbbf5310d7f59997dde562992b74f2a2d9b50
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gitlab.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index ecbc087f739f..ea8a3cda9e56 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -279,6 +279,18 @@ in {
 
       packages.pages = mkPackageOption pkgs "gitlab-pages" { };
 
+      packages.gitlab-rails = mkOption {
+        type = types.package;
+        default = gitlab-rails;
+        description = "The gitlab-rails package to use.";
+      };
+
+      packages.gitlab-rake = mkOption {
+        type = types.package;
+        default = gitlab-rake;
+        description = "The gitlab-rake package to use.";
+      };
+
       statePath = mkOption {
         type = types.str;
         default = "/var/gitlab/state";
