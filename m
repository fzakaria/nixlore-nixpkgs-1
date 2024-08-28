From: "Mathew Polzin" <matt.polzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ijq: add update script
Date: Wed, 28 Aug 2024 15:52:20 +0000
Message-ID: <337963.patch.a2a5c1948adb@nixpkgs.nixlore.dev>
In-Reply-To: <337963@nixpkgs.nixlore.dev>
References: <337963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337963/commits/a2a5c1948adbaf5bd8218477453c33c05c0f50da
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ij/ijq/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ij/ijq/package.nix b/pkgs/by-name/ij/ijq/package.nix
index 69514ad3c648..b9f9680608f9 100644
--- a/pkgs/by-name/ij/ijq/package.nix
+++ b/pkgs/by-name/ij/ijq/package.nix
@@ -6,6 +6,7 @@
   installShellFiles,
   makeBinaryWrapper,
   scdoc,
+  nix-update-script,
 }:
 
 buildGoModule rec {
@@ -43,6 +44,8 @@ buildGoModule rec {
       --prefix PATH : "${lib.makeBinPath [ jq ]}"
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Interactive wrapper for jq";
     mainProgram = "ijq";
