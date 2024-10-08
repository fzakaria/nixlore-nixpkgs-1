From: =?utf-8?q?Jos=C3=A9_Ribeiro?= <work@jlbribeiro.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] granted: set updateScript
Date: Tue, 08 Oct 2024 23:06:39 +0000
Message-ID: <347364.patch.b7b77c5f955b@nixpkgs.nixlore.dev>
In-Reply-To: <347364@nixpkgs.nixlore.dev>
References: <347364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347364/commits/b7b77c5f955b5dbb478b40048e64a6c954136114
X-GitHub-Login: jlbribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/granted/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gr/granted/package.nix b/pkgs/by-name/gr/granted/package.nix
index aa460683f544..c73a9c457092 100644
--- a/pkgs/by-name/gr/granted/package.nix
+++ b/pkgs/by-name/gr/granted/package.nix
@@ -2,6 +2,7 @@
   bash,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
 
   withFish ? false,
   fish,
@@ -82,6 +83,8 @@ buildGoModule rec {
         --replace /bin/fish ${fish}/bin/fish
     '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Easiest way to access your cloud";
     homepage = "https://github.com/common-fate/granted";
