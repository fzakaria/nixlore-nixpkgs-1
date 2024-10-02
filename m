From: "Benedikt Peetz" <benedikt.peetz@b-peetz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] invidious-router: format with `nixfmt-rfc-style`
Date: Wed, 02 Oct 2024 05:38:32 +0000
Message-ID: <345852.patch.9e050daa933c@nixpkgs.nixlore.dev>
In-Reply-To: <345852@nixpkgs.nixlore.dev>
References: <345852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345852/commits/9e050daa933c95c6bd699651f9bbf7ccbd17bc9d
X-GitHub-Login: bpeetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/invidious-router/package.nix | 41 ++++++++++----------
 1 file changed, 21 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/in/invidious-router/package.nix b/pkgs/by-name/in/invidious-router/package.nix
index d61e0076f957..a1c18856a886 100644
--- a/pkgs/by-name/in/invidious-router/package.nix
+++ b/pkgs/by-name/in/invidious-router/package.nix
@@ -2,29 +2,30 @@
   lib,
   buildGoModule,
   fetchFromGitLab,
-}: let
+}:
+let
   version = "1.1";
 in
-  buildGoModule {
-    pname = "invidious-router";
-    inherit version;
+buildGoModule {
+  pname = "invidious-router";
+  inherit version;
 
-    src = fetchFromGitLab {
-      owner = "gaincoder";
-      repo = "invidious-router";
-      rev = version;
-      hash = "sha256-t8KQqMPkBbVis1odDcSu+H0uvyvoFqCmtWoHqVRxmfc=";
-    };
+  src = fetchFromGitLab {
+    owner = "gaincoder";
+    repo = "invidious-router";
+    rev = version;
+    hash = "sha256-t8KQqMPkBbVis1odDcSu+H0uvyvoFqCmtWoHqVRxmfc=";
+  };
 
-    vendorHash = "sha256-c03vYidm8SkoesRVQZdg/bCp9LIpdTmpXdfwInlHBKk=";
+  vendorHash = "sha256-c03vYidm8SkoesRVQZdg/bCp9LIpdTmpXdfwInlHBKk=";
 
-    doCheck = true;
+  doCheck = true;
 
-    meta = {
-      homepage = "https://gitlab.com/gaincoder/invidious-router";
-      description = "Go application that routes requests to different Invidious instances based on their health status and (optional) response time";
-      license = with lib.licenses; [mit];
-      maintainers = with lib.maintainers; [sils];
-      mainProgram = "invidious-router";
-    };
-  }
+  meta = {
+    homepage = "https://gitlab.com/gaincoder/invidious-router";
+    description = "Go application that routes requests to different Invidious instances based on their health status and (optional) response time";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ sils ];
+    mainProgram = "invidious-router";
+  };
+}
