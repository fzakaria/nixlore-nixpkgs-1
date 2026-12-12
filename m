From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] voxtype: install desktop entry
Date: Sat, 12 Dec 2026 17:28:33 +0000
Message-ID: <601434.patch.7eb3ae5bceb2@nixpkgs.nixlore.dev>
In-Reply-To: <601434@nixpkgs.nixlore.dev>
References: <601434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601434/commits/7eb3ae5bceb2252fcdba06a04f67de195aa803cd
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install the upstream desktop entry and the launcher script that it starts. The script opens `voxtype configure` in a terminal emulator. Wrap the script to find `voxtype` and `notify-send`.

Assisted-by: Claude:claude-fable-5-2
---
 pkgs/by-name/vo/voxtype/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/vo/voxtype/package.nix b/pkgs/by-name/vo/voxtype/package.nix
index fe38de297f1c..1a0a0edc8c75 100644
--- a/pkgs/by-name/vo/voxtype/package.nix
+++ b/pkgs/by-name/vo/voxtype/package.nix
@@ -160,6 +160,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     install -Dm644 config/default.toml \
       $out/share/voxtype/default-config.toml
 
+    install -Dm644 packaging/voxtype-configure.desktop -t $out/share/applications
+    install -Dm755 packaging/scripts/voxtype-configure-launcher -t $out/bin
+    wrapProgram $out/bin/voxtype-configure-launcher \
+      --prefix PATH : $out/bin:${lib.makeBinPath [ libnotify ]}
+
     wrapProgram $out/bin/voxtype \
       --prefix PATH : ${
         (lib.makeBinPath (
