From: "Andy Zhang" <1329212+zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beeper: fix disable auto update
Date: Wed, 23 Apr 2025 23:28:35 +0000
Message-ID: <401264.patch.34688195ee54@nixpkgs.nixlore.dev>
In-Reply-To: <401264@nixpkgs.nixlore.dev>
References: <401264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401264/commits/34688195ee54eb98d76daad6adca0a75af749712
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beeper/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/be/beeper/package.nix b/pkgs/by-name/be/beeper/package.nix
index eba68ca2380e..54aca39be629 100644
--- a/pkgs/by-name/be/beeper/package.nix
+++ b/pkgs/by-name/be/beeper/package.nix
@@ -27,6 +27,10 @@ appimageTools.wrapType2 {
     # disable creating a desktop file and icon in the home folder during runtime
     linuxConfigFilename=$out/resources/app/build/main/linux-*.mjs
     echo "export function registerLinuxConfig() {}" > $linuxConfigFilename
+
+    # disable auto-updates
+    substituteInPlace $out/resources/app/build/main/main-entry-*.mjs --replace-fail \
+      "userConf.auto_update_disabled" "true"
   '';
 
   extraInstallCommands = ''
