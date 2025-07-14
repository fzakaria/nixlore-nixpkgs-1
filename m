From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mopidy-tidal: 0.3.9 -> 0.3.10
Date: Mon, 14 Jul 2025 10:25:42 +0000
Message-ID: <425050.patch.d66dc61db20d@nixpkgs.nixlore.dev>
In-Reply-To: <425050@nixpkgs.nixlore.dev>
References: <425050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425050/commits/d66dc61db20df6a7d316b58157184fc47bc24761
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mopidy/tidal.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/audio/mopidy/tidal.nix b/pkgs/applications/audio/mopidy/tidal.nix
index dcb5044a658a..5aa2b5c8ea00 100644
--- a/pkgs/applications/audio/mopidy/tidal.nix
+++ b/pkgs/applications/audio/mopidy/tidal.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "Mopidy-Tidal";
-  version = "0.3.9";
+  version = "0.3.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tehkillerbee";
     repo = "mopidy-tidal";
-    rev = "v${version}";
-    hash = "sha256-RFhuxsb6nQPYxkaeAEABQdCwjbmnOw5pnmYnx6gNCcg=";
+    tag = "v${version}";
+    hash = "sha256-hUYT9c4bEPfUU3f2ywK0MO0jDDLmM+3hp17XH4XJQt8=";
   };
 
   build-system = [ python3Packages.poetry-core ];
@@ -34,7 +34,7 @@ python3Packages.buildPythonApplication rec {
   meta = {
     description = "Mopidy extension for playing music from Tidal";
     homepage = "https://github.com/tehkillerbee/mopidy-tidal";
-    changelog = "https://github.com/tehkillerbee/mopidy-tidal/releases/tag/v${version}";
+    changelog = "https://github.com/tehkillerbee/mopidy-tidal/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
