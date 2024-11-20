From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] icmptx: init at 0.2-unstable-2023-11-07
Date: Wed, 20 Nov 2024 14:55:39 +0000
Message-ID: <357574.patch.15f3e978fe91@nixpkgs.nixlore.dev>
In-Reply-To: <357574@nixpkgs.nixlore.dev>
References: <357574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357574/commits/15f3e978fe914d14b5040a58311d94660414c829
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/jakkarth/icmptx
---
 pkgs/by-name/ic/icmptx/package.nix | 39 ++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ic/icmptx/package.nix

diff --git a/pkgs/by-name/ic/icmptx/package.nix b/pkgs/by-name/ic/icmptx/package.nix
new file mode 100644
index 000000000000..3031482c9d1c
--- /dev/null
+++ b/pkgs/by-name/ic/icmptx/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitea,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "icmptx";
+  version = "0.2-unstable-2023-11-07";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "jakkarth";
+    repo = "icmptx";
+    rev = "bffe9841f423da24f2d318773ec2f97db2805c0f";
+    hash = "sha256-4p84bn9YgrbMqfl65P3KASvWWYIO0rX5q3mlBJbOiUE=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm 755 icmptx "$out/bin/icmptx"
+    runHook postInstall
+  '';
+
+  strictDeps = true;
+
+  meta = {
+    description = "IP-over-ICMP tunnel";
+    homepage = "https://codeberg.org/jakkarth/icmptx";
+    license = with lib.licenses; [
+      # The README.md and the header in some program files claim GPL2 or later but the LICENSE file contains the GPL3
+      gpl2Plus
+      gpl3Plus
+    ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ Luflosi ];
+    mainProgram = "icmptx";
+  };
+})
