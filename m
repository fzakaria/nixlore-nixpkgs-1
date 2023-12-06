From: "gaykitty" <126119280+gaykitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] stargazer: Add nixosTests.stargazer to passthru.tests
Date: Wed, 06 Dec 2023 23:40:29 +0000
Message-ID: <272575.patch.2bdba0095ccf@nixpkgs.nixlore.dev>
In-Reply-To: <272575@nixpkgs.nixlore.dev>
References: <272575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272575/commits/2bdba0095ccf32e6f939eb7689ca744d6157002d
X-GitHub-Login: StarkZarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fe5f6ab623ef8ae59fa0d5d6c504048f5427d151)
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
