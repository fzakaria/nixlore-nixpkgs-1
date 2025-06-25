From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] speakersafetyd: add `nix-update-script`
Date: Wed, 25 Jun 2025 23:28:51 +0000
Message-ID: <420070.patch.f6ecfe5d2b49@nixpkgs.nixlore.dev>
In-Reply-To: <420070@nixpkgs.nixlore.dev>
References: <420070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420070/commits/f6ecfe5d2b4964d3defa725b6059bc95d004e6fa
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/speakersafetyd/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/sp/speakersafetyd/package.nix b/pkgs/by-name/sp/speakersafetyd/package.nix
index 15fc619dc4a8..5a2a940ad4ad 100644
--- a/pkgs/by-name/sp/speakersafetyd/package.nix
+++ b/pkgs/by-name/sp/speakersafetyd/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   alsa-lib,
   udevCheckHook,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -46,6 +47,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   dontCargoInstall = true;
   doInstallCheck = true;
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Userspace daemon that implements the Smart Amp protection model";
     mainProgram = "speakersafetyd";
