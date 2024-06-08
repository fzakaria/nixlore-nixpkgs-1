From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] beetsPackages.copyartifacts: fix build
Date: Sat, 08 Jun 2024 18:22:44 +0000
Message-ID: <318334.patch.10830cf99d6a@nixpkgs.nixlore.dev>
In-Reply-To: <318334@nixpkgs.nixlore.dev>
References: <318334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318334/commits/10830cf99d6af2e8026ec3a299c082afd6729135
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/beets/plugins/copyartifacts.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/audio/beets/plugins/copyartifacts.nix b/pkgs/tools/audio/beets/plugins/copyartifacts.nix
index 132eda28ed30..d9d95a9f25d9 100644
--- a/pkgs/tools/audio/beets/plugins/copyartifacts.nix
+++ b/pkgs/tools/audio/beets/plugins/copyartifacts.nix
@@ -19,11 +19,13 @@ python3Packages.buildPythonApplication rec {
 
   pytestFlagsArray = [ "-r fEs" ];
 
-  nativeCheckInputs = with python3Packages; [
-    pytestCheckHook
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
     beets
-    six
   ];
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
 
   meta = {
     description = "Beets plugin to move non-music files during the import process";
