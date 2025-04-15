From: "Braian A. Diez" <bdiez19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gowall: added update-script
Date: Tue, 15 Apr 2025 04:58:05 +0000
Message-ID: <398764.patch.5f70ed742fd0@nixpkgs.nixlore.dev>
In-Reply-To: <398764@nixpkgs.nixlore.dev>
References: <398764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398764/commits/5f70ed742fd0be16ce733dd40db1c26e6572c607
X-GitHub-Login: linuxmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gowall/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/go/gowall/package.nix b/pkgs/by-name/go/gowall/package.nix
index d65c73af404b..2d608cdb22f6 100644
--- a/pkgs/by-name/go/gowall/package.nix
+++ b/pkgs/by-name/go/gowall/package.nix
@@ -4,6 +4,7 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
+  nix-update-script,
 }:
 
 buildGoModule rec {
@@ -30,6 +31,8 @@ buildGoModule rec {
       --zsh <($out/bin/gowall completion zsh)
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     changelog = "https://github.com/Achno/gowall/releases/tag/v${version}";
     description = "Tool to convert a Wallpaper's color scheme / palette";
