From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] termshot: refactor
Date: Sun, 29 Dec 2024 16:04:36 +0000
Message-ID: <369168.patch.3aeb79f00f18@nixpkgs.nixlore.dev>
In-Reply-To: <369168@nixpkgs.nixlore.dev>
References: <369168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369168/commits/3aeb79f00f18099e853c64a90d6fcb0cae086989
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termshot/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/termshot/package.nix b/pkgs/by-name/te/termshot/package.nix
index 85d39a6f00b8..b2cccc198b77 100644
--- a/pkgs/by-name/te/termshot/package.nix
+++ b/pkgs/by-name/te/termshot/package.nix
@@ -2,6 +2,9 @@
   lib,
   fetchFromGitHub,
   buildGoModule,
+  testers,
+  termshot,
+  nix-update-script,
 }:
 buildGoModule rec {
   pname = "termshot";
@@ -10,7 +13,7 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "homeport";
     repo = "termshot";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-vvSUdXVLuc3GmxPX9SzSeb8vbmqjhSLjXd9nmU7Q46g=";
   };
 
@@ -22,9 +25,15 @@ buildGoModule rec {
     "-X github.com/homeport/termshot/internal/cmd.version=${version}"
   ];
 
+  passthru = {
+    tests.version = testers.testVersion { package = termshot; };
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Creates screenshots based on terminal command output";
     homepage = "https://github.com/homeport/termshot";
+    changelog = "https://github.com/homeport/termshot/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ defelo ];
     mainProgram = "termshot";
