From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tempo: add passthru.updateScript
Date: Tue, 14 Jan 2025 20:52:06 +0000
Message-ID: <373849.patch.a60c98c59b92@nixpkgs.nixlore.dev>
In-Reply-To: <373849@nixpkgs.nixlore.dev>
References: <373849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373849/commits/a60c98c59b92839726108738e664e0caebd31252
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tempo/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/te/tempo/package.nix b/pkgs/by-name/te/tempo/package.nix
index 2bb64950f8e5..c95307051417 100644
--- a/pkgs/by-name/te/tempo/package.nix
+++ b/pkgs/by-name/te/tempo/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGo122Module,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 # Does not build with Go 1.23
@@ -39,6 +40,8 @@ buildGo122Module rec {
   # tests use docker
   doCheck = false;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "High volume, minimal dependency trace storage";
     license = licenses.asl20;
