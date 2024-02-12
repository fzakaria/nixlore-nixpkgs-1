From: "nitrocode" <7775707+nitrocode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/team-list: add cloudposse team for atmos
Date: Mon, 12 Feb 2024 15:49:31 +0000
Message-ID: <288320.patch.b7b5ba669fea@nixpkgs.nixlore.dev>
In-Reply-To: <288320@nixpkgs.nixlore.dev>
References: <288320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288320/commits/b7b5ba669fea7c43c3f6fbc63e5565dccc2aadc0
X-GitHub-Login: nitrocode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: nitrocode <7775707+nitrocode@users.noreply.github.com>
---
 maintainers/maintainer-list.nix                        | 6 ++++++
 maintainers/team-list.nix                              | 9 +++++++++
 pkgs/applications/networking/cluster/atmos/default.nix | 2 +-
 3 files changed, 16 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ff66c73fb0c0..07188615013e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5176,6 +5176,12 @@
       fingerprint = "389A 78CB CD88 5E0C 4701  DEB9 FD42 C7D0 D414 94C8";
     }];
   };
+  dudymas = {
+    email = "jeremy.white@cloudposse.com";
+    github = "dudymas";
+    githubId = 928448;
+    name = "Jeremy White";
+  };
   dukc = {
     email = "ajieskola@gmail.com";
     github = "dukc";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 39c1ddcc33c4..3c4e7c2842fd 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -137,6 +137,15 @@ with lib.maintainers; {
     enableFeatureFreezePing = true;
   };
 
+  cloudposse = {
+    members = [
+      dudymas
+    ];
+    scope = "Maintain atmos and applications made by the Cloud Posse team.";
+    shortName = "CloudPosse";
+    enableFeatureFreezePing = true;
+  };
+
   coq = {
     members = [
       cohencyril
diff --git a/pkgs/applications/networking/cluster/atmos/default.nix b/pkgs/applications/networking/cluster/atmos/default.nix
index cb313d833dae..2cc299a6b2ed 100644
--- a/pkgs/applications/networking/cluster/atmos/default.nix
+++ b/pkgs/applications/networking/cluster/atmos/default.nix
@@ -37,6 +37,6 @@ buildGoModule rec {
     changelog = "https://github.com/cloudposse/atmos/releases/tag/v${version}";
     description = "Universal Tool for DevOps and Cloud Automation (works with terraform, helm, helmfile, etc)";
     license = licenses.asl20;
-    maintainers = with maintainers; [ rb ];
+    maintainers = with maintainers; [ ] ++ teams.cloudposse.members;
   };
 }
