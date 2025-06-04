From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] dust: enable tests
Date: Wed, 04 Jun 2025 21:31:19 +0000
Message-ID: <414061.patch.f4fdc977bb79@nixpkgs.nixlore.dev>
In-Reply-To: <414061@nixpkgs.nixlore.dev>
References: <414061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414061/commits/f4fdc977bb7990211705ce0d94a4eff31dd5200c
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 813693e40cb544e0678533e55cda2a0ce2f01560)
---
 pkgs/by-name/du/dust/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/du/dust/package.nix b/pkgs/by-name/du/dust/package.nix
index 5d5a33ce0db5..a0eb8ecc462d 100644
--- a/pkgs/by-name/du/dust/package.nix
+++ b/pkgs/by-name/du/dust/package.nix
@@ -31,7 +31,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  doCheck = false;
+  checkFlags = [
+    # disable tests that depend on the unicode files we removed above
+    "--skip=test_show_files_by_type"
+  ];
+
+  preCheck = ''
+    # These tests depend on the disk format of the build host.
+    rm tests/test_exact_output.rs
+    rm tests/tests_symlinks.rs
+  '';
 
   postInstall = ''
     installManPage man-page/dust.1
