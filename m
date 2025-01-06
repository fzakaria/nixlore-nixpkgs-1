From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mame: add version check hook
Date: Mon, 06 Jan 2025 12:33:26 +0000
Message-ID: <371422.patch.66ec56eddb0e@nixpkgs.nixlore.dev>
In-Reply-To: <371422@nixpkgs.nixlore.dev>
References: <371422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371422/commits/66ec56eddb0e1c152fcd8442b8790b65ec4f204c
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/mame/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/emulators/mame/default.nix b/pkgs/applications/emulators/mame/default.nix
index f66e9144de38..b5b760caa955 100644
--- a/pkgs/applications/emulators/mame/default.nix
+++ b/pkgs/applications/emulators/mame/default.nix
@@ -28,6 +28,7 @@
   rapidjson,
   sqlite,
   utf8proc,
+  versionCheckHook,
   which,
   writeScript,
   zlib,
@@ -191,6 +192,10 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = [ "-h" ];
+
   passthru.updateScript = writeScript "mame-update-script" ''
     #!/usr/bin/env nix-shell
     #!nix-shell -i bash -p curl common-updater-scripts jq
