From: "Eloy Coto" <eloy.coto@acalustra.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] espflash: 3.2.0 -> 3.3.0
Date: Tue, 14 Jan 2025 11:29:52 +0000
Message-ID: <373704.patch.8b708df01aac@nixpkgs.nixlore.dev>
In-Reply-To: <373704@nixpkgs.nixlore.dev>
References: <373704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373704/commits/8b708df01aac94a650ca4a74d1d58a834a098ede
X-GitHub-Login: eloycoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added new version of espflash, there is a issue with a docstring, with
the args[1] when is called using cargo test, so skipping that test and
I'll submit the change upstream.

Test issue:
https://github.com/esp-rs/espflash/blob/3c5de2b996db21defec41c1b912a481e1133d501/espflash/src/cli/monitor/external_processors.rs#L22

Release:
https://github.com/esp-rs/espflash/releases/tag/v3.3.0

Signed-off-by: Eloy Coto <eloy.coto@acalustra.com>
---
 pkgs/by-name/es/espflash/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/es/espflash/package.nix b/pkgs/by-name/es/espflash/package.nix
index cacf6c09070a..30974ff77b20 100644
--- a/pkgs/by-name/es/espflash/package.nix
+++ b/pkgs/by-name/es/espflash/package.nix
@@ -15,13 +15,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "espflash";
-  version = "3.2.0";
+  version = "3.3.0";
 
   src = fetchFromGitHub {
     owner = "esp-rs";
     repo = "espflash";
     tag = "v${version}";
-    hash = "sha256-X9VTwXk/6zAkQb5P9Wz8Pt4oIt2xXfff9dhGb8wauG4=";
+    hash = "sha256-8qFq+OyidW8Bwla6alk/9pXLe3zayHkz5LsqI3jwgY0=";
   };
 
   nativeBuildInputs = [
@@ -43,7 +43,10 @@ rustPlatform.buildRustPackage rec {
       SystemConfiguration
     ];
 
-  cargoHash = "sha256-3xUDsznzIRlfGwVuIH1+Ub5tE/ST981KZS/2TAKaBAE=";
+  cargoHash = "sha256-04bBLTpsQNDP0ExvAOjwp3beOktC8rQqFtfEu6d+DWY=";
+  checkFlags = [
+    "--skip cli::monitor::external_processors"
+  ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd espflash \
