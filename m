From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nexusmods-app: set INSTALL_TRYEXEC in desktop entry
Date: Mon, 30 Jun 2025 14:15:58 +0000
Message-ID: <421259.patch.5099a914b88d@nixpkgs.nixlore.dev>
In-Reply-To: <421259@nixpkgs.nixlore.dev>
References: <421259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421259/commits/5099a914b88dbbedbc476f45578974246b91010f
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.12 added a new `INSTALL_TRYEXEC` template to the desktop entry, in
https://github.com/Nexus-Mods/NexusMods.App/pull/3215

Replacing this template fixes an invalid desktop entry being installed.

Fixes https://github.com/NixOS/nixpkgs/issues/421241
---
 pkgs/by-name/ne/nexusmods-app/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
index db80cd831a8e..f386b51ecb15 100644
--- a/pkgs/by-name/ne/nexusmods-app/package.nix
+++ b/pkgs/by-name/ne/nexusmods-app/package.nix
@@ -76,13 +76,15 @@ buildDotnetModule (finalAttrs: {
     ${lib.strings.toShellVars {
       inherit (finalAttrs.meta) mainProgram;
       INSTALL_EXEC = "\${INSTALL_EXEC}";
+      INSTALL_TRYEXEC = "\${INSTALL_TRYEXEC}";
     }}
 
     # Desktop entry
     # As per #308324, use mainProgram from PATH, instead of $out/bin/NexusMods.App
     install -D -m 444 -t $out/share/applications src/NexusMods.App/com.nexusmods.app.desktop
     substituteInPlace $out/share/applications/com.nexusmods.app.desktop \
-      --replace-fail "$INSTALL_EXEC" "$mainProgram"
+      --replace-fail "$INSTALL_EXEC" "$mainProgram" \
+      --replace-fail "$INSTALL_TRYEXEC" "$mainProgram"
 
     # AppStream metadata
     install -D -m 444 -t $out/share/metainfo src/NexusMods.App/com.nexusmods.app.metainfo.xml
