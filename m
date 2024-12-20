From: =?utf-8?q?David_Chocholat=C3=BD?= <chocholaty.david@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jjui: Add update script using nix-update
Date: Fri, 20 Dec 2024 09:59:51 +0000
Message-ID: <366761.patch.226587381bac@nixpkgs.nixlore.dev>
In-Reply-To: <366761@nixpkgs.nixlore.dev>
References: <366761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366761/commits/226587381bac07f7d518b5f6c313fdce7ed7794b
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jj/jjui/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/jj/jjui/package.nix b/pkgs/by-name/jj/jjui/package.nix
index 9ad1b3cd6bcd..31930afb6f63 100644
--- a/pkgs/by-name/jj/jjui/package.nix
+++ b/pkgs/by-name/jj/jjui/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
 }:
 buildGoModule {
   pname = "jjui";
@@ -20,6 +21,8 @@ buildGoModule {
     mv $out/bin/cmd $out/bin/jjui
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "A TUI for Jujutsu VCS";
     homepage = "https://github.com/idursun/jjui";
