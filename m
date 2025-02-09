From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] authelia: move web to arguments as authelia-web
Date: Sun, 09 Feb 2025 09:26:46 +0000
Message-ID: <380576.patch.d0e8b2ea0c5c@nixpkgs.nixlore.dev>
In-Reply-To: <380576@nixpkgs.nixlore.dev>
References: <380576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380576/commits/d0e8b2ea0c5c683b48307d985aa87deaec588106
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/authelia/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/authelia/default.nix b/pkgs/servers/authelia/default.nix
index 2c49c09b0550..364060ca90d2 100644
--- a/pkgs/servers/authelia/default.nix
+++ b/pkgs/servers/authelia/default.nix
@@ -7,6 +7,7 @@
   installShellFiles,
   callPackage,
   nixosTests,
+  authelia-web ? callPackage ./web.nix { inherit nodejs pnpm fetchFromGitHub; },
 }:
 
 let
@@ -16,7 +17,8 @@ let
     src
     vendorHash
     ;
-  web = callPackage ./web.nix { inherit nodejs pnpm fetchFromGitHub; };
+
+  web = authelia-web;
 in
 buildGoModule rec {
   inherit
