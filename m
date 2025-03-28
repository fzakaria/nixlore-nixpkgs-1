From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/25] sensu-go-{agent,backend,cli}: unpin Go builder
Date: Fri, 28 Mar 2025 14:36:37 +0000
Message-ID: <394017.patch.75779d02f256@nixpkgs.nixlore.dev>
In-Reply-To: <394017@nixpkgs.nixlore.dev>
References: <394017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394017/commits/75779d02f256dee7f34638de9c59a303e060addc
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/servers/monitoring/sensu-go/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/sensu-go/default.nix b/pkgs/servers/monitoring/sensu-go/default.nix
index 2ddfdb4f4de6..9181b19189df 100644
--- a/pkgs/servers/monitoring/sensu-go/default.nix
+++ b/pkgs/servers/monitoring/sensu-go/default.nix
@@ -1,5 +1,5 @@
 {
-  buildGo122Module,
+  buildGoModule,
   fetchFromGitHub,
   lib,
 }:
@@ -12,7 +12,7 @@ let
       postInstall ? "",
       mainProgram,
     }:
-    buildGo122Module rec {
+    buildGoModule rec {
       inherit pname;
       version = "6.11.0";
       shortRev = "9587df6"; # for internal version info
