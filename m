From: "Kiara Grouwstra" <kiara.grouwstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nickel: 1.9.1 -> 1.10.0
Date: Fri, 14 Feb 2025 16:58:26 +0000
Message-ID: <382096.patch.e706698b7809@nixpkgs.nixlore.dev>
In-Reply-To: <382096@nixpkgs.nixlore.dev>
References: <382096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382096/commits/e706698b78096ebed55677d920ad10b478f84c96
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

release notes: https://github.com/tweag/nickel/releases/tag/1.10.0
---
 pkgs/by-name/ni/nickel/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nickel/package.nix b/pkgs/by-name/ni/nickel/package.nix
index 888fc9e5a764..8c7e4d3747fa 100644
--- a/pkgs/by-name/ni/nickel/package.nix
+++ b/pkgs/by-name/ni/nickel/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "nickel";
-  version = "1.9.1";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "tweag";
     repo = "nickel";
     tag = version;
-    hash = "sha256-oOcVbAWNj0iVC3128QF4lKYfZbasqegwIfzv7qD8fDs=";
+    hash = "sha256-CnEGC4SnLRfAPl3WTv83xertH2ulG5onseZpq3vxfwc=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-q0qcnpZkOr3AhdOO8p7einogeSDafh277eT7/yU2+YQ=";
+  cargoHash = "sha256-CyO+W4332fJmeF2CL+9CCdPuion8MrxzkPotLA7my3U=";
 
   cargoBuildFlags = [
     "-p nickel-lang-cli"
@@ -51,6 +51,12 @@ rustPlatform.buildRustPackage rec {
 
   passthru.updateScript = nix-update-script { };
 
+  checkFlags = [
+    # https://github.com/tweag/nickel/blob/1.10.0/git/tests/main.rs#L60
+    # `cmd.current_dir(repo.path()).output()` errors with `NotFound`
+    "--skip=fetch_targets"
+  ];
+
   meta = with lib; {
     homepage = "https://nickel-lang.org/";
     description = "Better configuration for less";
