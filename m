From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] niri: add versionCheckHook
Date: Tue, 25 Feb 2025 01:27:39 +0000
Message-ID: <384921.patch.cc5eed6fdf32@nixpkgs.nixlore.dev>
In-Reply-To: <384921@nixpkgs.nixlore.dev>
References: <384921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384921/commits/cc5eed6fdf32fd9f527957bec80b6bae683572ad
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 92a55af5c56ef5d5ce31ad9c2a75e79fab4a1f88)
---
 pkgs/by-name/ni/niri/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
index a6bd68774585..bfc76a616612 100644
--- a/pkgs/by-name/ni/niri/package.nix
+++ b/pkgs/by-name/ni/niri/package.nix
@@ -8,6 +8,7 @@
   libinput,
   libxkbcommon,
   mesa,
+  versionCheckHook,
   nix-update-script,
   pango,
   pipewire,
@@ -102,6 +103,10 @@ rustPlatform.buildRustPackage rec {
     );
   };
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
   passthru = {
     providedSessions = [ "niri" ];
     updateScript = nix-update-script { };
