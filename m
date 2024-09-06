From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mautrix-meta: add updateScript
Date: Fri, 06 Sep 2024 08:33:26 +0000
Message-ID: <340028.patch.5b0018f4ce62@nixpkgs.nixlore.dev>
In-Reply-To: <340028@nixpkgs.nixlore.dev>
References: <340028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340028/commits/5b0018f4ce62e41debbb32c9b6bef4eac3598a02
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 941bb6bf9b15a7542d2f1ac27d757024f4845b0c)
---
 pkgs/by-name/ma/mautrix-meta/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ma/mautrix-meta/package.nix b/pkgs/by-name/ma/mautrix-meta/package.nix
index e96c33cc165a..316fd8dbb4d5 100644
--- a/pkgs/by-name/ma/mautrix-meta/package.nix
+++ b/pkgs/by-name/ma/mautrix-meta/package.nix
@@ -1,6 +1,7 @@
 { buildGoModule
 , config
 , fetchFromGitHub
+, nix-update-script
 , lib
 , nixosTests
 , olm
@@ -37,8 +38,11 @@ buildGoModule rec {
         mautrix-meta-sqlite
         ;
     };
+
+    updateScript = nix-update-script { };
   };
 
+
   meta = {
     homepage = "https://github.com/mautrix/meta";
     description = "Matrix <-> Facebook and Mautrix <-> Instagram hybrid puppeting/relaybot bridge";
