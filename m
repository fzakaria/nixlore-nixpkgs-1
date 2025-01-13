From: "normalc" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] ruffle-bin: wip: remove nix-update-script
Date: Mon, 13 Jan 2025 18:32:30 +0000
Message-ID: <373520.patch.ce781501786f@nixpkgs.nixlore.dev>
In-Reply-To: <373520@nixpkgs.nixlore.dev>
References: <373520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373520/commits/ce781501786f715988d9694393a8d66cf0d029df
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/ruffle-bin/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/ru/ruffle-bin/package.nix b/pkgs/by-name/ru/ruffle-bin/package.nix
index 4f6a2cf369e8..a8c4751fbd7f 100644
--- a/pkgs/by-name/ru/ruffle-bin/package.nix
+++ b/pkgs/by-name/ru/ruffle-bin/package.nix
@@ -10,14 +10,12 @@
   libxkbcommon,
   vulkan-loader,
   xorg,
-  nix-update-script,
   openh264,
   xorgSupport ? stdenvNoCC.hostPlatform.isLinux,
 }:
 let
   pname = "ruffle-bin";
   version = "nightly-2025-01-13";
-  passthru.updateScript = nix-update-script { extraArgs = [ "--version=unstable" ]; };
 
   openh264-2-4-1 = openh264.overrideAttrs (old: {
     src = fetchFromGitHub {
@@ -32,7 +30,6 @@ let
     inherit
       pname
       version
-      passthru
       meta
       ;
 
