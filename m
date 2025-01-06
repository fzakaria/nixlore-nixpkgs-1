From: =?utf-8?q?Jan_van_Br=C3=BCgge?= <supermanitu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] authentik: Fix ak script for systemd units
Date: Mon, 06 Jan 2025 12:10:35 +0000
Message-ID: <371414.patch.807a2678d55e@nixpkgs.nixlore.dev>
In-Reply-To: <371414@nixpkgs.nixlore.dev>
References: <371414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371414/commits/807a2678d55e6ee51843e5714ccefec63b57d522
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5bff874fd63b4c972c289a4f3ca30a7f90d17420)
---
 pkgs/by-name/au/authentik/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
index 4f57139a0d70..9b4187b15896 100644
--- a/pkgs/by-name/au/authentik/package.nix
+++ b/pkgs/by-name/au/authentik/package.nix
@@ -343,6 +343,11 @@ stdenvNoCC.mkDerivation {
   postPatch = ''
     rm Makefile
     patchShebangs lifecycle/ak
+
+    # This causes issues in systemd services
+    substituteInPlace lifecycle/ak \
+      --replace-fail 'printf' '>&2 printf' \
+      --replace-fail '>/dev/stderr' ""
   '';
 
   installPhase = ''
