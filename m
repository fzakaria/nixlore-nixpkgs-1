From: "Marvin Vogt" <m@rvinvogt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hanko: add updateScript
Date: Wed, 08 Jan 2025 22:22:35 +0000
Message-ID: <372233.patch.5ed39c27f28c@nixpkgs.nixlore.dev>
In-Reply-To: <372233@nixpkgs.nixlore.dev>
References: <372233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372233/commits/5ed39c27f28c3a0a60c810b98ce80a21e5329a7d
X-GitHub-Login: marvinvogt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hanko/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ha/hanko/package.nix b/pkgs/by-name/ha/hanko/package.nix
index 4b9eff1b10dc..3cc546a630ad 100644
--- a/pkgs/by-name/ha/hanko/package.nix
+++ b/pkgs/by-name/ha/hanko/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   installShellFiles,
   rustPlatform,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -17,6 +18,10 @@ rustPlatform.buildRustPackage rec {
   };
   cargoHash = "sha256-rlKFS1ppUoyZ1X2PeG8tEB44Ysqi7kCLqR+ECVIdPjs=";
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   nativeBuildInputs = [ installShellFiles ];
 
   postInstall = ''
