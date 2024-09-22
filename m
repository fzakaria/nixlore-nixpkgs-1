From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ophis: 0-unstable-2019-04-13 -> 2.2-unstable-2024-07-28
Date: Sun, 22 Sep 2024 23:33:30 +0000
Message-ID: <343825.patch.0b9965801d9f@nixpkgs.nixlore.dev>
In-Reply-To: <343825@nixpkgs.nixlore.dev>
References: <343825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343825/commits/0b9965801d9f4373e06771f7e9a325b58f7b4e34
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/ophis/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/ophis/package.nix b/pkgs/by-name/op/ophis/package.nix
index 745bf1d3fc16..a3f93a76da3f 100644
--- a/pkgs/by-name/op/ophis/package.nix
+++ b/pkgs/by-name/op/ophis/package.nix
@@ -8,16 +8,17 @@
 let
   self = python3Packages.buildPythonApplication {
     pname = "ophis";
-    version = "0-unstable-2019-04-13";
+    version = "2.2-unstable-2024-07-28";
+    pyproject = true;
 
     src = fetchFromGitHub {
       owner = "michaelcmartin";
       repo = "Ophis";
-      rev = "99f074da278d4ec80689c0e22e20c5552ea12512";
-      hash = "sha256-2x8vwLTSngqQqmVrVh/mM4peATgaRqOSwrfm5XCkg/g=";
+      rev = "6a5e5a586832e828b598e8162457e673a6c38275";
+      hash = "sha256-cxgSgAypS02AO9vjYjNWDY/cx7kxLt1Bdw8HGgGGBhU=";
     };
 
-    sourceRoot = "${self.src.name}/src";
+    build-system = [ python3Packages.setuptools ];
 
     passthru = {
       updateScript = unstableGitUpdater { };
