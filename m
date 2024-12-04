From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] caprine: add updateScript
Date: Wed, 04 Dec 2024 19:02:44 +0000
Message-ID: <361842.patch.97c81d554d8b@nixpkgs.nixlore.dev>
In-Reply-To: <361842@nixpkgs.nixlore.dev>
References: <361842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361842/commits/97c81d554d8bd747c70f093e3145205c25eee1dd
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

easier to call update command for me
---
 pkgs/by-name/ca/caprine/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ca/caprine/package.nix b/pkgs/by-name/ca/caprine/package.nix
index 9d89f45435ee..1440c3b5977b 100644
--- a/pkgs/by-name/ca/caprine/package.nix
+++ b/pkgs/by-name/ca/caprine/package.nix
@@ -6,6 +6,7 @@
   makeDesktopItem,
   copyDesktopItems,
   electron,
+  nix-update-script,
 }:
 
 buildNpmPackage rec {
@@ -79,6 +80,8 @@ buildNpmPackage rec {
     })
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     changelog = "https://github.com/sindresorhus/caprine/releases/tag/${src.rev}";
     description = "Elegant Facebook Messenger desktop app";
