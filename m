From: "Patryk Wychowaniec" <pwychowaniec@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcloud: fix download link
Date: Thu, 12 Dec 2024 10:00:19 +0000
Message-ID: <364533.patch.4c68917bb3a1@nixpkgs.nixlore.dev>
In-Reply-To: <364533@nixpkgs.nixlore.dev>
References: <364533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364533/commits/4c68917bb3a1f40e34f223647ae61ed053c0f96d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Over the last bump I accidentally pasted link for the 32-bit version of
pCloud instead of the 64-bit one, causing it to get ignored by the
patchelf hook.

Closes #364040.

(cherry picked from commit fcadbd2854fc3b69e3b7d6b36ef703d579dc11d9)
---
 pkgs/by-name/pc/pcloud/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pc/pcloud/package.nix b/pkgs/by-name/pc/pcloud/package.nix
index 58309913995b..c075971d15dc 100644
--- a/pkgs/by-name/pc/pcloud/package.nix
+++ b/pkgs/by-name/pc/pcloud/package.nix
@@ -39,12 +39,12 @@
 let
   pname = "pcloud";
   version = "1.14.8";
-  code = "XZ6qNX5ZgodGJnOmGT5jY4UaBxqEVVbaUzGX";
+  code = "XZxqNX5Z7nKd4XMTlkbMbnuRDuhyfL1g5efk";
 
   # Archive link's codes: https://www.pcloud.com/release-notes/linux.html
   src = fetchzip {
     url = "https://api.pcloud.com/getpubzip?code=${code}&filename=pcloud-${version}.zip";
-    hash = "sha256-o26HI1v6VzF14d261M1rWp8wlM4O6uL4YJ/cmkwqRXU=";
+    hash = "sha256-+uWvaNA9mCF9vkBbNnsak+h11mcl9QBamBhMzt68Rfc=";
   };
 
   appimageContents = appimageTools.extractType2 {
