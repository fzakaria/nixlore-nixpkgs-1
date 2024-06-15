From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] garnet: add updateScript
Date: Sat, 15 Jun 2024 00:39:48 +0000
Message-ID: <319943.patch.45217e7de909@nixpkgs.nixlore.dev>
In-Reply-To: <319943@nixpkgs.nixlore.dev>
References: <319943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319943/commits/45217e7de9098528ea7041fad63b4a880d0f8f19
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/garnet/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ga/garnet/package.nix b/pkgs/by-name/ga/garnet/package.nix
index da38100f4199..a209ba7de0e1 100644
--- a/pkgs/by-name/ga/garnet/package.nix
+++ b/pkgs/by-name/ga/garnet/package.nix
@@ -3,6 +3,7 @@
   buildDotnetModule,
   fetchFromGitHub,
   dotnetCorePackages,
+  nix-update-script,
 }:
 buildDotnetModule rec {
   pname = "garnet";
@@ -26,6 +27,10 @@ buildDotnetModule rec {
     "net8.0"
   ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Remote cache-store from Microsoft Research";
     longDescription = ''
