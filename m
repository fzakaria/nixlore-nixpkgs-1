From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nix-update-script: nixfmt-rfc-style
Date: Mon, 16 Sep 2024 21:03:50 +0000
Message-ID: <342397.patch.ca641eb04b55@nixpkgs.nixlore.dev>
In-Reply-To: <342397@nixpkgs.nixlore.dev>
References: <342397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342397/commits/ca641eb04b554d2cb463c93c948a003eae1dd901
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-update/nix-update-script.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ni/nix-update/nix-update-script.nix b/pkgs/by-name/ni/nix-update/nix-update-script.nix
index 342b1677c6de..82da510d5061 100644
--- a/pkgs/by-name/ni/nix-update/nix-update-script.nix
+++ b/pkgs/by-name/ni/nix-update/nix-update-script.nix
@@ -1,7 +1,11 @@
-{ lib, nix-update }:
+{
+  lib,
+  nix-update,
+}:
 
-{ attrPath ? null
-, extraArgs ? [ ]
+{
+  attrPath ? null,
+  extraArgs ? [ ],
 }:
 
-[ "${lib.getExe nix-update}" ] ++ extraArgs ++ lib.optional (attrPath != null) attrPath
+[ "${lib.getExe nix-update}" ] ++ extraArgs ++ lib.optionals (attrPath != null) [ attrPath ]
