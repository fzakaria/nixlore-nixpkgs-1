From: "imikado" <imikado@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] godot: add dlopen-noted libs to export-bin test
Date: Sat, 12 Dec 2026 12:27:09 +0000
Message-ID: <601314.patch.0ca355fe5374@nixpkgs.nixlore.dev>
In-Reply-To: <601314@nixpkgs.nixlore.dev>
References: <601314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601314/commits/0ca355fe5374b6d56808a06e440ac585f8d3a337
X-GitHub-Login: imikado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/tools/godot/common.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
index d2dffb51ce67..d99932067a37 100644
--- a/pkgs/development/tools/godot/common.nix
+++ b/pkgs/development/tools/godot/common.nix
@@ -337,6 +337,14 @@ let
                     nativeBuildInputs =
                       prev.nativeBuildInputs or [ ] ++ lib.optional stdenv.hostPlatform.isElf autoPatchelfHook;
 
+                    # libraries listed in the templates' .note.dlopen section
+                    buildInputs =
+                      prev.buildInputs or [ ]
+                      ++ lib.optionals stdenv.hostPlatform.isLinux [
+                        dbus
+                        udev
+                      ];
+
                     # stripping dlls results in:
                     # Failed to load System.Private.CoreLib.dll (error code 0x8007000B)
                     stripExclude = lib.optionals withMono [ "*.dll" ];
