From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bark-server: 2.1.9 -> 2.2.0
Date: Fri, 18 Apr 2025 19:24:07 +0000
Message-ID: <399828.patch.d66fd9360c36@nixpkgs.nixlore.dev>
In-Reply-To: <399828@nixpkgs.nixlore.dev>
References: <399828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399828/commits/d66fd9360c36767fb2cb26958506b99f7dcdd737
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bark-server/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ba/bark-server/package.nix b/pkgs/by-name/ba/bark-server/package.nix
index 167a709fac5a..8022dc1851fb 100644
--- a/pkgs/by-name/ba/bark-server/package.nix
+++ b/pkgs/by-name/ba/bark-server/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule rec {
   pname = "bark-server";
-  version = "2.1.9";
+  version = "2.2.0";
 
   src = fetchFromGitHub {
     owner = "Finb";
     repo = "bark-server";
     tag = "v${version}";
-    hash = "sha256-bZWX47krx9V0qXg6Yl8yQbX1zd5DtsWkIBLi0bDxrpA=";
+    hash = "sha256-c3kMGD4JuLAP/Ms2dJBAl85urvranGGIicTmx4gIhNM=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -35,10 +35,13 @@ buildGoModule rec {
   ];
 
   preBuild = ''
-    ldflags+=" -X \"main.buildDate=$(cat SOURCE_DATE_EPOCH)\""
-    ldflags+=" -X main.commitID==$(cat COMMIT)"
+    ldflags+=" -X \"main.buildDate=$(<SOURCE_DATE_EPOCH)\""
+    ldflags+=" -X main.commitID==$(<COMMIT)"
   '';
 
+  # All tests require network
+  doCheck = false;
+
   doInstallCheck = true;
 
   versionCheckProgramArg = "-v";
