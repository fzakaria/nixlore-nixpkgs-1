From: "gaykitty" <126119280+gaykitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] stargazer: Add nixosTests.stargazer to passthru.tests
Date: Sat, 25 Nov 2023 00:56:22 +0000
Message-ID: <269766.patch.fe5f6ab623ef@nixpkgs.nixlore.dev>
In-Reply-To: <269766@nixpkgs.nixlore.dev>
References: <269766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269766/commits/fe5f6ab623ef8ae59fa0d5d6c504048f5427d151
X-GitHub-Login: gaykitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/gemini/stargazer/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/gemini/stargazer/default.nix b/pkgs/servers/gemini/stargazer/default.nix
index 60dae05b70e7..5d346ec15a0c 100644
--- a/pkgs/servers/gemini/stargazer/default.nix
+++ b/pkgs/servers/gemini/stargazer/default.nix
@@ -5,6 +5,7 @@
 , installShellFiles
 , scdoc
 , Security
+, nixosTests
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -22,6 +23,10 @@ rustPlatform.buildRustPackage rec {
 
   doCheck = false; # Uses external testing framework that requires network
 
+  passthru.tests = {
+    basic-functionality = nixosTests.stargazer;
+  };
+
   nativeBuildInputs = [ installShellFiles scdoc ];
 
   buildInputs = lib.optional stdenv.isDarwin Security;
