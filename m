From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mox: use finalAttrs
Date: Mon, 07 Jul 2025 09:40:19 +0000
Message-ID: <423158.patch.f7a90b20d085@nixpkgs.nixlore.dev>
In-Reply-To: <423158@nixpkgs.nixlore.dev>
References: <423158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423158/commits/f7a90b20d08537073d71a1c9b77d3691c78e4158
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mox/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/mo/mox/package.nix b/pkgs/by-name/mo/mox/package.nix
index 8997a9604b75..69fdf396f202 100644
--- a/pkgs/by-name/mo/mox/package.nix
+++ b/pkgs/by-name/mo/mox/package.nix
@@ -4,14 +4,14 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "mox";
   version = "0.0.15";
 
   src = fetchFromGitHub {
     owner = "mjl-";
     repo = "mox";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-apIV+nClXTUbmCssnvgG9UwpTNTHTe6FgLCxp14/s0A=";
   };
 
@@ -23,8 +23,8 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/mjl-/mox/moxvar.Version=${version}"
-    "-X github.com/mjl-/mox/moxvar.VersionBare=${version}"
+    "-X github.com/mjl-/mox/moxvar.Version=${finalAttrs.version}"
+    "-X github.com/mjl-/mox/moxvar.VersionBare=${finalAttrs.version}"
   ];
 
   meta = {
@@ -37,4 +37,4 @@ buildGoModule rec {
       kotatsuyaki
     ];
   };
-}
+})
