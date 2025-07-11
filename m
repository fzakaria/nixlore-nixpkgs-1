From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] navidromePlugins.discord-rich-presence: init at 1.0.0
Date: Fri, 11 Jul 2025 23:56:17 +0000
Message-ID: <424464.patch.9b42026d7d06@nixpkgs.nixlore.dev>
In-Reply-To: <424464@nixpkgs.nixlore.dev>
References: <424464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424464/commits/9b42026d7d06affac6fe159f4a48573933d004af
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/discord-rich-presence/package.nix | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/na/navidrome/plugins/discord-rich-presence/package.nix

diff --git a/pkgs/by-name/na/navidrome/plugins/discord-rich-presence/package.nix b/pkgs/by-name/na/navidrome/plugins/discord-rich-presence/package.nix
new file mode 100644
index 000000000000..07ebe9440af5
--- /dev/null
+++ b/pkgs/by-name/na/navidrome/plugins/discord-rich-presence/package.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  pkgs,
+  buildNavidromePlugin,
+}:
+buildNavidromePlugin rec {
+  pname = "discord-rich-presence-plugin";
+  version = "1.0.0";
+
+  src = pkgs.fetchFromGitHub {
+    owner = "navidrome";
+    repo = "discord-rich-presence-plugin";
+    tag = "v${version}";
+    hash = "sha256-YH1K6uagIloQQ4gdezKMAfx9KbGL9chiTx/i8CiH4io=";
+  };
+
+  vendorHash = "sha256-M5dI0gNfy2x9IVN1284pdvUaCui0sgxFCC+9weq2ipM=";
+
+  meta = {
+    description = "Displays your currently playing track in your Discord status";
+    homepage = "https://github.com/navidrome/discord-rich-presence-plugin";
+    license = lib.licenses.gpl3Only;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+  };
+}
