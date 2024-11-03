From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] {kotatogram-desktop,_64gram,materialgram}: fix overriding withWebkit
Date: Sun, 03 Nov 2024 22:45:38 +0000
Message-ID: <353524.patch.6d9632a2df14@nixpkgs.nixlore.dev>
In-Reply-To: <353524@nixpkgs.nixlore.dev>
References: <353524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353524/commits/6d9632a2df14cbf176574660b9d2553a8a699162
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/telegram/kotatogram-desktop/default.nix  | 2 ++
 pkgs/by-name/_6/_64gram/package.nix                             | 2 ++
 pkgs/by-name/ma/materialgram/package.nix                        | 2 ++
 3 files changed, 6 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
index 5d28d7ad31c9..36b350daf944 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
@@ -5,6 +5,7 @@
   fetchpatch,
   libsForQt5,
   yasm,
+  withWebkit ? true,
 }:
 
 let
@@ -36,6 +37,7 @@ let
 in
 telegram-desktop.override {
   pname = "kotatogram-desktop";
+  inherit withWebkit;
   unwrapped = (telegram-desktop.unwrapped.override { inherit tg_owt; }).overrideAttrs {
     pname = "kotatogram-desktop-unwrapped";
     version = "${version}-unstable-2024-09-27";
diff --git a/pkgs/by-name/_6/_64gram/package.nix b/pkgs/by-name/_6/_64gram/package.nix
index 193cd94d1cc6..422c6a3d57b9 100644
--- a/pkgs/by-name/_6/_64gram/package.nix
+++ b/pkgs/by-name/_6/_64gram/package.nix
@@ -4,10 +4,12 @@
   fetchFromGitHub,
   fetchpatch,
   telegram-desktop,
+  withWebkit ? true,
 }:
 
 telegram-desktop.override {
   pname = "64gram";
+  inherit withWebkit;
   unwrapped = telegram-desktop.unwrapped.overrideAttrs (old: rec {
     pname = "64gram-unwrapped";
     version = "1.1.45";
diff --git a/pkgs/by-name/ma/materialgram/package.nix b/pkgs/by-name/ma/materialgram/package.nix
index 4c4a24348cd1..651a60bb4b00 100644
--- a/pkgs/by-name/ma/materialgram/package.nix
+++ b/pkgs/by-name/ma/materialgram/package.nix
@@ -2,10 +2,12 @@
   lib,
   telegram-desktop,
   fetchFromGitHub,
+  withWebkit ? true,
 }:
 
 telegram-desktop.override {
   pname = "materialgram";
+  inherit withWebkit;
   unwrapped = telegram-desktop.unwrapped.overrideAttrs (
     finalAttrs: previousAttrs: {
       pname = "materialgram-unwrapped";
