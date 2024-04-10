From: "Aditya" <adityayadav11082@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] _64gram: add nix-update-script
Date: Wed, 10 Apr 2024 09:52:52 +0000
Message-ID: <303071.patch.5deb1d364e08@nixpkgs.nixlore.dev>
In-Reply-To: <303071@nixpkgs.nixlore.dev>
References: <303071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303071/commits/5deb1d364e08750871668322c4b39c4f7a750d21
X-GitHub-Login: clot27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_6/_64gram/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/_6/_64gram/package.nix b/pkgs/by-name/_6/_64gram/package.nix
index e8a28081c040..959a2ad5d17e 100644
--- a/pkgs/by-name/_6/_64gram/package.nix
+++ b/pkgs/by-name/_6/_64gram/package.nix
@@ -2,6 +2,7 @@
 , stdenv
 , fetchFromGitHub
 , telegram-desktop
+, nix-update-script
 }:
 
 telegram-desktop.overrideAttrs (old: rec {
@@ -17,6 +18,8 @@ telegram-desktop.overrideAttrs (old: rec {
     hash = "sha256-QWHC1NAAKpH9zU7cplCW2rNYckY87bpU7MEZ1ytSi58=";
   };
 
+  passthru.updateScript = nix-update-script {};
+
   meta = with lib; {
     description = "An unofficial Telegram Desktop providing Windows 64bit build and extra features";
     license = licenses.gpl3Only;
