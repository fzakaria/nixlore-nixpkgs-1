From: "Raphael Groemmer" <mail@rapsn.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krew: add missing runtime dependency git
Date: Wed, 05 Jun 2024 16:36:31 +0000
Message-ID: <317499.patch.79c54e02dcc7@nixpkgs.nixlore.dev>
In-Reply-To: <317499@nixpkgs.nixlore.dev>
References: <317499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317499/commits/79c54e02dcc79272eb6253fcd788d5205ff7da2c
X-GitHub-Login: RAPSNX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/krew/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/krew/default.nix b/pkgs/development/tools/krew/default.nix
index 8fc0570800a9..490fc4b94a76 100644
--- a/pkgs/development/tools/krew/default.nix
+++ b/pkgs/development/tools/krew/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub, makeWrapper, gitMinimal }:
 
 buildGoModule rec {
   pname = "krew";
@@ -15,6 +15,13 @@ buildGoModule rec {
 
   subPackages = [ "cmd/krew" ];
 
+  nativeBuildInputs = [ makeWrapper ];
+
+  postFixup = ''
+    wrapProgram $out/bin/krew \
+      --prefix PATH : ${lib.makeBinPath [ gitMinimal ]}
+  '';
+
   meta = with lib; {
     description = "Package manager for kubectl plugins";
     mainProgram = "krew";
