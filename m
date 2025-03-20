From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] umu-launcher-unwrapped: add update script
Date: Thu, 20 Mar 2025 13:41:28 +0000
Message-ID: <391570.patch.ecbe4f7ff2ac@nixpkgs.nixlore.dev>
In-Reply-To: <391570@nixpkgs.nixlore.dev>
References: <391570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391570/commits/ecbe4f7ff2acb1b3dc8d8322aa8b65d7adbc28ac
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/um/umu-launcher-unwrapped/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/um/umu-launcher-unwrapped/package.nix b/pkgs/by-name/um/umu-launcher-unwrapped/package.nix
index 967103de982f..0f775632bc07 100644
--- a/pkgs/by-name/um/umu-launcher-unwrapped/package.nix
+++ b/pkgs/by-name/um/umu-launcher-unwrapped/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   hatch,
   lib,
+  nix-update-script,
   python3Packages,
   rustPlatform,
   scdoc,
@@ -83,6 +84,8 @@ python3Packages.buildPythonPackage rec {
     "test_parse_args_noopts"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Unified launcher for Windows games on Linux using the Steam Linux Runtime and Tools";
     changelog = "https://github.com/Open-Wine-Components/umu-launcher/releases/tag/${version}";
