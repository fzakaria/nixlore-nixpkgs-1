From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] bluetuith: add update script
Date: Sat, 30 Dec 2023 21:50:48 +0000
Message-ID: <277797.patch.ef5476448e0b@nixpkgs.nixlore.dev>
In-Reply-To: <277797@nixpkgs.nixlore.dev>
References: <277797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277797/commits/ef5476448e0b77e8e96a756e15081bc7dead9f0b
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluetuith/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bl/bluetuith/package.nix b/pkgs/by-name/bl/bluetuith/package.nix
index eb357e4e03d5..3eaebf7cd5d4 100644
--- a/pkgs/by-name/bl/bluetuith/package.nix
+++ b/pkgs/by-name/bl/bluetuith/package.nix
@@ -1,4 +1,8 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, nix-update-script
+}:
 
 buildGoModule rec {
   pname = "bluetuith";
@@ -21,6 +25,8 @@ buildGoModule rec {
     "-X github.com/darkhz/bluetuith/cmd.Version=${version}@nixpkgs"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "TUI-based bluetooth connection manager";
     longDescription = ''
