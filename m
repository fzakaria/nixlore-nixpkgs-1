From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] ubports-click: nixfmt
Date: Tue, 24 Dec 2024 10:30:13 +0000
Message-ID: <367871.patch.dba1cb7d78c8@nixpkgs.nixlore.dev>
In-Reply-To: <367871@nixpkgs.nixlore.dev>
References: <367871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367871/commits/dba1cb7d78c8c6cca892b070166502bc9e5888a0
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ub/ubports-click/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ub/ubports-click/package.nix b/pkgs/by-name/ub/ubports-click/package.nix
index 7cf007b91f9e..c6597596e206 100644
--- a/pkgs/by-name/ub/ubports-click/package.nix
+++ b/pkgs/by-name/ub/ubports-click/package.nix
@@ -155,9 +155,12 @@ let
       changelog = "https://gitlab.com/ubports/development/core/click/-/blob/${version}/ChangeLog";
       license = lib.licenses.gpl3Only;
       mainProgram = "click";
-      maintainers = with lib.maintainers; [
-        ilyakooo0
-      ] ++ lib.teams.lomiri.members;
+      maintainers =
+        with lib.maintainers;
+        [
+          ilyakooo0
+        ]
+        ++ lib.teams.lomiri.members;
       platforms = lib.platforms.linux;
       pkgConfigModules = [
         "click-0.4"
@@ -165,7 +168,8 @@ let
     };
   };
 in
-self // {
+self
+// {
   passthru = self.passthru // {
     tests.pkg-config = testers.hasPkgConfigModules {
       package = self;
