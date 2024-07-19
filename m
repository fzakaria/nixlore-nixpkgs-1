From: "AveryanAlex" <alex@averyan.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tartube: use overrided youtube-dl in moviepy
Date: Fri, 19 Jul 2024 17:42:40 +0000
Message-ID: <328492.patch.b9c0744f9ced@nixpkgs.nixlore.dev>
In-Reply-To: <328492@nixpkgs.nixlore.dev>
References: <328492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328492/commits/b9c0744f9ced4dec832acfb5b6c7099b7142a2e2
X-GitHub-Login: AveryanAlex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/tartube/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/tartube/default.nix b/pkgs/applications/video/tartube/default.nix
index 057484d379e8..999e7bb95e59 100644
--- a/pkgs/applications/video/tartube/default.nix
+++ b/pkgs/applications/video/tartube/default.nix
@@ -32,7 +32,7 @@ python3Packages.buildPythonApplication rec {
   strictDeps = false;
 
   propagatedBuildInputs = with python3Packages; [
-    moviepy
+    (moviepy.override { inherit youtube-dl; })
     pygobject3
     pyxdg
     requests
