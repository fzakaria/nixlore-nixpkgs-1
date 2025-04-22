From: "Soham S Gumaste" <sgumas2@uic.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] shell-gpt: Add missing dependencies for functions feature.
Date: Tue, 22 Apr 2025 11:12:49 +0000
Message-ID: <400812.patch.e4cd4192a8bb@nixpkgs.nixlore.dev>
In-Reply-To: <400812@nixpkgs.nixlore.dev>
References: <400812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400812/commits/e4cd4192a8bb0cf7cba269e3a83773dfe2d37394
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shell-gpt/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/shell-gpt/package.nix b/pkgs/by-name/sh/shell-gpt/package.nix
index 87442def7299..87fa28a486ba 100644
--- a/pkgs/by-name/sh/shell-gpt/package.nix
+++ b/pkgs/by-name/sh/shell-gpt/package.nix
@@ -22,11 +22,14 @@ python3.pkgs.buildPythonApplication rec {
     "distro"
     "typer"
     "instructor"
+    "jinja2"
   ];
 
   build-system = with python3.pkgs; [ hatchling ];
 
   propagatedBuildInputs = with python3.pkgs; [
+    jinja2
+    requests
     click
     distro
     instructor
@@ -43,7 +46,10 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://github.com/TheR1D/shell_gpt";
     changelog = "https://github.com/TheR1D/shell_gpt/releases/tag/${version}";
     license = licenses.mit;
-    maintainers = with maintainers; [ mglolenstine ];
+    maintainers = with maintainers; [
+      mglolenstine
+      SohamG
+    ];
     mainProgram = "sgpt";
   };
 }
