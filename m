From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mox: add updateScript
Date: Mon, 07 Jul 2025 09:40:21 +0000
Message-ID: <423158.patch.46697bcabc53@nixpkgs.nixlore.dev>
In-Reply-To: <423158@nixpkgs.nixlore.dev>
References: <423158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423158/commits/46697bcabc53e6582e746b08e1de8c5711b6982e
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mox/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/mo/mox/package.nix b/pkgs/by-name/mo/mox/package.nix
index a223f42d2634..bf9d26a53fdb 100644
--- a/pkgs/by-name/mo/mox/package.nix
+++ b/pkgs/by-name/mo/mox/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
@@ -27,6 +28,8 @@ buildGoModule (finalAttrs: {
     "-X github.com/mjl-/mox/moxvar.VersionBare=${finalAttrs.version}"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Modern full-featured open source secure mail server for low-maintenance self-hosted email";
     mainProgram = "mox";
