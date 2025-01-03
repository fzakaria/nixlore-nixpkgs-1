From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "wesnoth: pin to boost183 to restore the build"
Date: Fri, 03 Jan 2025 14:04:21 +0000
Message-ID: <370612.patch.9c163546ee0f@nixpkgs.nixlore.dev>
In-Reply-To: <370612@nixpkgs.nixlore.dev>
References: <370612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370612/commits/9c163546ee0f9fdbc52b88d34aed74d88de5be83
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer required with 1.18.3.

This reverts commit e780bc8e5e3c25ee131dc99c92c119203c2886f7.
---
 pkgs/top-level/all-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3dbd8ab633b6..cc85069f3b69 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16918,8 +16918,6 @@ with pkgs;
 
   wesnoth = callPackage ../games/wesnoth {
     inherit (darwin.apple_sdk.frameworks) Cocoa Foundation;
-    # fails to build against latest boost
-    boost = boost183;
     # wesnoth requires lua built with c++, see https://github.com/wesnoth/wesnoth/pull/8234
     lua = lua5_4.override {
       postConfigure = ''
