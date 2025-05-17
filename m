From: "VoidNoi" <voidnoi@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] serenityos-emoji-font: init at 1.0
Date: Sat, 17 May 2025 00:17:39 +0000
Message-ID: <407770.patch.f6d4ab5a8973@nixpkgs.nixlore.dev>
In-Reply-To: <407770@nixpkgs.nixlore.dev>
References: <407770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407770/commits/f6d4ab5a8973d326201b4fb0d9cfc171f47ecba3
X-GitHub-Login: VoidNoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

serenityos-emoji-font: init at 1.0
---
 .../fonts/serenityos-emoji-font/default.nix   | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/data/fonts/serenityos-emoji-font/default.nix

diff --git a/pkgs/data/fonts/serenityos-emoji-font/default.nix b/pkgs/data/fonts/serenityos-emoji-font/default.nix
new file mode 100644
index 000000000000..739fd7f1fe9e
--- /dev/null
+++ b/pkgs/data/fonts/serenityos-emoji-font/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+stdenv.mkDerivation {
+  pname = "serenityos-emoji-font";
+  version = "1.0";
+  src = fetchurl {
+    url = "https://linusg.github.io/serenityos-emoji-font/SerenityOS-Emoji.ttf";
+    hash = "sha256-V4lBNZNyr9hS/kMIWkSuLv+Av7xH9jXBjRofVOYeQ6I=";
+    downloadToTemp = true;
+    recursiveHash = true;
+    postFetch = ''
+      install -D $downloadedFile $out/SerenityOS-Emoji.ttf
+    '';
+  };
+  dontUnpack = true;
+
+  installPhase = ''
+    mkdir -p $out/share/fonts
+    cp -r $src $out/share/fonts/truetype
+  '';
+
+  meta = with lib; {
+    description = "😃 The SerenityOS pixel art emojis as a TTF";
+    homepage = "https://emoji.serenityos.org/";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [
+      voidnoi
+    ];
+  };
+}
