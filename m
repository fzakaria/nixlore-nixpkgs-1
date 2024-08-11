From: "pinage404" <pinage404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] masklint: add update script
Date: Sun, 11 Aug 2024 16:10:30 +0000
Message-ID: <333939.patch.8f2a876d3aca@nixpkgs.nixlore.dev>
In-Reply-To: <333939@nixpkgs.nixlore.dev>
References: <333939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333939/commits/8f2a876d3acafe14501d9e3f755f8a2e5046a6a7
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/masklint/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ma/masklint/package.nix b/pkgs/by-name/ma/masklint/package.nix
index 2d039fb27dbd..cdbe973621a4 100644
--- a/pkgs/by-name/ma/masklint/package.nix
+++ b/pkgs/by-name/ma/masklint/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 let
@@ -20,6 +21,8 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-dbcz66t9fLhFjFkDMQ6VJmKa/lI/x2J7sHbguamA4Pw=";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Lint your mask targets";
     homepage = "https://github.com/brumhard/masklint";
