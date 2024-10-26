From: "cdunder" <cdunder@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] wprs: add sanity test.
Date: Sat, 26 Oct 2024 00:16:24 +0000
Message-ID: <351309.patch.fe815c1b4378@nixpkgs.nixlore.dev>
In-Reply-To: <351309@nixpkgs.nixlore.dev>
References: <351309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351309/commits/fe815c1b4378c3798fde6f9f3567a3a276e38775
X-GitHub-Login: fbettag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wp/wprs/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/wp/wprs/package.nix b/pkgs/by-name/wp/wprs/package.nix
index 6924a0f25a59..829992ed8fbb 100644
--- a/pkgs/by-name/wp/wprs/package.nix
+++ b/pkgs/by-name/wp/wprs/package.nix
@@ -5,6 +5,8 @@
   pkg-config,
   libxkbcommon,
   python3,
+  runCommand,
+  wprs,
 }:
 rustPlatform.buildRustPackage {
   pname = "wprs";
@@ -40,6 +42,10 @@ rustPlatform.buildRustPackage {
     cp  wprs "$out/bin/wprs"
   '';
 
+  passthru.tests.sanity = runCommand "wprs-sanity" { nativeBuildInputs = [ wprs ]; } ''
+    ${wprs}/bin/wprs -h > /dev/null && touch $out
+  '';
+
   meta = with lib; {
     description = "rootless remote desktop access for remote Wayland";
     license = licenses.asl20;
