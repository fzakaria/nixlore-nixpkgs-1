From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] vfkit: use nix-update-script for automated updates
Date: Fri, 10 Jan 2025 14:45:19 +0000
Message-ID: <372672.patch.58baede83de9@nixpkgs.nixlore.dev>
In-Reply-To: <372672@nixpkgs.nixlore.dev>
References: <372672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372672/commits/58baede83de9b38c8ad5c7a55365e35c0bf49b74
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vf/vfkit/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/vf/vfkit/package.nix b/pkgs/by-name/vf/vfkit/package.nix
index bba85ce7f198..1f53387dae78 100644
--- a/pkgs/by-name/vf/vfkit/package.nix
+++ b/pkgs/by-name/vf/vfkit/package.nix
@@ -4,6 +4,7 @@
   buildGoModule,
   darwin,
   fetchFromGitHub,
+  nix-update-script,
   testers,
   vfkit,
 }:
@@ -45,6 +46,8 @@ buildGoModule rec {
     version = testers.testVersion { package = vfkit; };
   };
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Simple command line tool to start VMs through the macOS Virtualization framework";
     homepage = "https://github.com/crc-org/vfkit";
