From: "Reno Dakota" <170618376+paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] headache: add codesign for darwin
Date: Sun, 27 Oct 2024 01:10:06 +0000
Message-ID: <351545.patch.27f2eeb8699f@nixpkgs.nixlore.dev>
In-Reply-To: <351545@nixpkgs.nixlore.dev>
References: <351545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351545/commits/27f2eeb8699f25feb907e0ac20c7a21ed7f86bf5
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/headache/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/headache/default.nix b/pkgs/development/tools/headache/default.nix
index b5f5e55f3f79..93077f31104d 100644
--- a/pkgs/development/tools/headache/default.nix
+++ b/pkgs/development/tools/headache/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitHub, nix-update-script, ocamlPackages }:
+{ lib, stdenv, fetchFromGitHub, nix-update-script, ocamlPackages, darwin }:
 
 let
   inherit (ocamlPackages) buildDunePackage camomile;
@@ -15,6 +15,8 @@ buildDunePackage rec {
     sha256 = "sha256-UXQIIsCyJZN4qos7Si7LLm9vQueOduUmLeYHuyT2GZo=";
   };
 
+  nativeBuildInputs = lib.optional stdenv.hostPlatform.isDarwin darwin.sigtool;
+
   propagatedBuildInputs = [
     camomile
   ];
