From: "Braian A. Diez" <bdiez19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] feroxbuster: added update-script
Date: Fri, 28 Mar 2025 15:05:44 +0000
Message-ID: <394022.patch.d1a9a6068893@nixpkgs.nixlore.dev>
In-Reply-To: <394022@nixpkgs.nixlore.dev>
References: <394022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394022/commits/d1a9a606889350903b942bb5a2022a011b224045
X-GitHub-Login: linuxmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/feroxbuster/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/security/feroxbuster/default.nix b/pkgs/tools/security/feroxbuster/default.nix
index 38cded3af940..3caea82f0ec2 100644
--- a/pkgs/tools/security/feroxbuster/default.nix
+++ b/pkgs/tools/security/feroxbuster/default.nix
@@ -7,6 +7,7 @@
   rustPlatform,
   Security,
   SystemConfiguration,
+  nix-update-script,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "feroxbuster";
@@ -45,6 +46,8 @@ rustPlatform.buildRustPackage rec {
   # Tests require network access
   doCheck = false;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Fast, simple, recursive content discovery tool";
     homepage = "https://github.com/epi052/feroxbuster";
