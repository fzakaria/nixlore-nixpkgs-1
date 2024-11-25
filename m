From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] proxmox-auto-install-assistant: switch to versionCheckHook
Date: Mon, 25 Nov 2024 10:15:12 +0000
Message-ID: <358939.patch.97dd1a61b779@nixpkgs.nixlore.dev>
In-Reply-To: <358939@nixpkgs.nixlore.dev>
References: <358939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358939/commits/97dd1a61b7794e62260c46214a2ac2d5a870ab4d
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 pkgs/by-name/pr/proxmox-auto-install-assistant/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proxmox-auto-install-assistant/package.nix b/pkgs/by-name/pr/proxmox-auto-install-assistant/package.nix
index 7b8cbd76b794..acc15ff2c81f 100644
--- a/pkgs/by-name/pr/proxmox-auto-install-assistant/package.nix
+++ b/pkgs/by-name/pr/proxmox-auto-install-assistant/package.nix
@@ -3,9 +3,9 @@
   fetchgit,
   rustPlatform,
   testers,
-  proxmox-auto-install-assistant,
   pkg-config,
   openssl,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -38,7 +38,9 @@ rustPlatform.buildRustPackage rec {
     patchelf --remove-needed libssl.so.3 $out/bin/proxmox-auto-install-assistant
   '';
 
-  passthru.tests.version = testers.testVersion { package = proxmox-auto-install-assistant; };
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = [ "--version" ];
 
   meta = {
     description = "Tool to prepare a Proxmox installation ISO for automated installations";
