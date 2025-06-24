From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fosrl-gerbil: minor refactoring
Date: Tue, 24 Jun 2025 11:28:16 +0000
Message-ID: <419532.patch.c463263dcfb7@nixpkgs.nixlore.dev>
In-Reply-To: <419532@nixpkgs.nixlore.dev>
References: <419532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419532/commits/c463263dcfb7c0edcf5f6b3d137838b7bd456be9
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Reorders some attributes to keep the hashes closer together.
- Adds myself as a maintainer.
- Removes the unused `replaceVars` attribute from the function header.
- Removes the `fosrl-` prefix from `pname`.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/fo/fosrl-gerbil/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fo/fosrl-gerbil/package.nix b/pkgs/by-name/fo/fosrl-gerbil/package.nix
index fc2f5a5fabce..ffe8cffe4fdd 100644
--- a/pkgs/by-name/fo/fosrl-gerbil/package.nix
+++ b/pkgs/by-name/fo/fosrl-gerbil/package.nix
@@ -3,11 +3,10 @@
   iptables,
   fetchFromGitHub,
   buildGoModule,
-  replaceVars,
 }:
 
 buildGoModule rec {
-  pname = "fosrl-gerbil";
+  pname = "gerbil";
   version = "1.0.0";
 
   src = fetchFromGitHub {
@@ -16,21 +15,25 @@ buildGoModule rec {
     tag = version;
     hash = "sha256-6ZmnokXmn4KIfNZT9HrraYP4fjfY2C0sK+xAJyq/pkU=";
   };
+
+  vendorHash = "sha256-lYJjw+V94oxILu+akUnzGACtsU7CLGwljysRvyUk+yA=";
+
   # patch out the /usr/sbin/iptables
   postPatch = ''
     substituteInPlace main.go \
       --replace-fail '/usr/sbin/iptables' '${lib.getExe iptables}'
   '';
 
-  vendorHash = "sha256-lYJjw+V94oxILu+akUnzGACtsU7CLGwljysRvyUk+yA=";
-
   meta = {
     description = "Simple WireGuard interface management server";
     mainProgram = "gerbil";
     homepage = "https://github.com/fosrl/gerbil";
     changelog = "https://github.com/fosrl/gerbil/releases/tag/${version}";
     license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ jackr ];
+    maintainers = with lib.maintainers; [
+      jackr
+      sigmasquadron
+    ];
     platforms = lib.platforms.linux;
   };
 }
