From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mautrix-meta: add updateScript
Date: Sun, 01 Sep 2024 09:42:19 +0000
Message-ID: <338768.patch.941bb6bf9b15@nixpkgs.nixlore.dev>
In-Reply-To: <338768@nixpkgs.nixlore.dev>
References: <338768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338768/commits/941bb6bf9b15a7542d2f1ac27d757024f4845b0c
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-meta/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ma/mautrix-meta/package.nix b/pkgs/by-name/ma/mautrix-meta/package.nix
index 0f9d67727f2a..8e2737fcc4f1 100644
--- a/pkgs/by-name/ma/mautrix-meta/package.nix
+++ b/pkgs/by-name/ma/mautrix-meta/package.nix
@@ -1,5 +1,6 @@
 { buildGoModule
 , fetchFromGitHub
+, nix-update-script
 , lib
 , nixosTests
 , olm
@@ -29,8 +30,11 @@ buildGoModule rec {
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
