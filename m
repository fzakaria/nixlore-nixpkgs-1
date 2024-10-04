From: "Picnoir" <picnoir@alternativebit.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nsncd: add passthru.(updateScript|tests)
Date: Fri, 04 Oct 2024 07:46:49 +0000
Message-ID: <346366.patch.1672d58a3a3a@nixpkgs.nixlore.dev>
In-Reply-To: <346366@nixpkgs.nixlore.dev>
References: <346366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346366/commits/1672d58a3a3adc5dc104ecd96f3dfd1cf55030ab
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nsncd/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/os-specific/linux/nsncd/default.nix b/pkgs/os-specific/linux/nsncd/default.nix
index 84f7e3c6c258..f235fa0646cb 100644
--- a/pkgs/os-specific/linux/nsncd/default.nix
+++ b/pkgs/os-specific/linux/nsncd/default.nix
@@ -3,6 +3,8 @@
   stdenv,
   fetchFromGitHub,
   rustPlatform,
+  nix-update-script,
+  nixosTests,
 }:
 
 rustPlatform.buildRustPackage {
@@ -40,4 +42,9 @@ rustPlatform.buildRustPackage {
     # never built on aarch64-darwin, x86_64-darwin since first introduction in nixpkgs
     broken = stdenv.hostPlatform.isDarwin;
   };
+
+  passthru = {
+    tests.nscd = nixosTests.nscd;
+    updateScript = nix-update-script { };
+  };
 }
