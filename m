From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] await: 1.0.5 -> 1.0.7
Date: Sun, 24 Nov 2024 11:33:40 +0000
Message-ID: <358679.patch.d867dbd06b59@nixpkgs.nixlore.dev>
In-Reply-To: <358679@nixpkgs.nixlore.dev>
References: <358679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358679/commits/d867dbd06b596085fa2acb244b329689301839fd
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a5fb39cb8754b4c9e004415a66b1381d1ce33835)
---
 pkgs/by-name/aw/await/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/aw/await/package.nix b/pkgs/by-name/aw/await/package.nix
index 8369cd6015ae..b2b74d8a0eb0 100644
--- a/pkgs/by-name/aw/await/package.nix
+++ b/pkgs/by-name/aw/await/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "await";
-  version = "1.0.5";
+  version = "1.0.7";
 
   src = fetchFromGitHub {
     owner = "slavaGanzin";
     repo = "await";
-    rev = "v${version}";
-    hash = "sha256-0U9eLQDvHnRUJt46AI4bDWZfGynqjaWs9teidWP3RsA=";
+    rev = version;
+    hash = "sha256-Yrit1WdWIfjwqbjvyjrPT3EqSSkooYX+uoOstbxy//I=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
@@ -40,6 +40,7 @@ stdenv.mkDerivation rec {
     versionCheckHook
   ];
   doInstallCheck = true;
+  versionCheckProgramArg = [ "--version" ];
 
   meta = with lib; {
     description = "Small binary that runs a list of commands in parallel and awaits termination";
