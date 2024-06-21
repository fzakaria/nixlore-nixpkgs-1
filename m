From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nexusmods-app: use `enableUnfree` in name + description
Date: Fri, 21 Jun 2024 03:08:56 +0000
Message-ID: <321405.patch.7071c2050c64@nixpkgs.nixlore.dev>
In-Reply-To: <321405@nixpkgs.nixlore.dev>
References: <321405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321405/commits/7071c2050c64bf7b58bfe42378fd85ec58b0be59
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Append `-unfree` to package name
- Append whether or not RAR format mods are supported to the description
---
 pkgs/by-name/ne/nexusmods-app/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
index ea3bcc45e777..63de56b4e14f 100644
--- a/pkgs/by-name/ne/nexusmods-app/package.nix
+++ b/pkgs/by-name/ne/nexusmods-app/package.nix
@@ -18,7 +18,7 @@ let
   _7zzWithOptionalUnfreeRarSupport = _7zz.override { inherit enableUnfree; };
 in
 buildDotnetModule rec {
-  pname = "nexusmods-app";
+  pname = "nexusmods-app" + lib.strings.optionalString enableUnfree "-unfree";
 
   version = "0.4.1";
 
@@ -103,7 +103,10 @@ buildDotnetModule rec {
   };
 
   meta = {
-    description = "Game mod installer, creator and manager";
+    description =
+      "Game mod manager, "
+      + (if enableUnfree then "includes" else "use the unfree version if you need")
+      + " support for mods packaged in RAR files";
     mainProgram = "NexusMods.App";
     homepage = "https://github.com/Nexus-Mods/NexusMods.App";
     changelog = "https://github.com/Nexus-Mods/NexusMods.App/releases/tag/${src.rev}";
