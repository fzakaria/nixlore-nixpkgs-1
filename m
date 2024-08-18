From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cvc5: enable tests
Date: Sun, 18 Aug 2024 13:57:48 +0000
Message-ID: <335614.patch.cde5405d2e33@nixpkgs.nixlore.dev>
In-Reply-To: <335614@nixpkgs.nixlore.dev>
References: <335614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335614/commits/cde5405d2e33d08d88e3925bca3651d547b26d77
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

more thoroughness can be achieved by "enabling assertions"
but that will require more work to get passing
---
 pkgs/applications/science/logic/cvc5/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/science/logic/cvc5/default.nix b/pkgs/applications/science/logic/cvc5/default.nix
index c3b9af935dd5..6fc2b1b7c972 100644
--- a/pkgs/applications/science/logic/cvc5/default.nix
+++ b/pkgs/applications/science/logic/cvc5/default.nix
@@ -28,6 +28,8 @@ stdenv.mkDerivation rec {
     "-DANTLR3_JAR=${antlr3_4}/lib/antlr/antlr-3.4-complete.jar"
   ];
 
+  doCheck = true;
+
   meta = with lib; {
     description = "High-performance theorem prover and SMT solver";
     mainProgram = "cvc5";
