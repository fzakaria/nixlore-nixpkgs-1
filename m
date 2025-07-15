From: "Philipp Riegger" <philipp@riegger.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] resumed: add update script
Date: Tue, 15 Jul 2025 10:53:28 +0000
Message-ID: <425386.patch.6b9c927db056@nixpkgs.nixlore.dev>
In-Reply-To: <425386@nixpkgs.nixlore.dev>
References: <425386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425386/commits/6b9c927db056717d2503ca0b2d06f04ef7c5a315
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/resumed/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/re/resumed/package.nix b/pkgs/by-name/re/resumed/package.nix
index bc1d5ade1ed9..1139afd959e9 100644
--- a/pkgs/by-name/re/resumed/package.nix
+++ b/pkgs/by-name/re/resumed/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 buildNpmPackage rec {
@@ -17,6 +18,8 @@ buildNpmPackage rec {
 
   npmDepsHash = "sha256-7Wdf8NaizgIExeX+Kc8wn5f20al0bnxRpFoPy6p40jw=";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Lightweight JSON Resume builder, no-frills alternative to resume-cli";
     homepage = "https://github.com/rbardini/resumed";
