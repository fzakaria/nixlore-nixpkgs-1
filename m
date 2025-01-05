From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] chatterino7: init at 7.5.2
Date: Sun, 05 Jan 2025 16:42:01 +0000
Message-ID: <371181.patch.22375daedfb8@nixpkgs.nixlore.dev>
In-Reply-To: <371181@nixpkgs.nixlore.dev>
References: <371181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371181/commits/22375daedfb8d709097e5f9539945f213906734c
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chatterino7/package.nix | 42 +++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ch/chatterino7/package.nix

diff --git a/pkgs/by-name/ch/chatterino7/package.nix b/pkgs/by-name/ch/chatterino7/package.nix
new file mode 100644
index 000000000000..44472bee0c36
--- /dev/null
+++ b/pkgs/by-name/ch/chatterino7/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  chatterino2,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+(chatterino2.buildChatterino {
+  enableAvifSupport = true;
+}).overrideAttrs
+  (
+    finalAttrs: _: {
+      pname = "chatterino7";
+      version = "7.5.2";
+
+      src = fetchFromGitHub {
+        owner = "SevenTV";
+        repo = "chatterino7";
+        tag = "v${finalAttrs.version}";
+        hash = "sha256-kQeW9Qa8NPs47xUlqggS4Df4fxIoknG8O5IBdOeIo+4=";
+        fetchSubmodules = true;
+      };
+
+      passthru.updateScript = nix-update-script { };
+
+      meta = {
+        description = "Chat client for Twitch chat";
+        mainProgram = "chatterino";
+        longDescription = ''
+          Chatterino is a chat client for Twitch chat. It aims to be an
+          improved/extended version of the Twitch web chat. Chatterino 7 is
+          a fork of Chatterino 2, which contains additional 7TV features
+          not found in Chatterino 2.
+        '';
+        homepage = "https://github.com/SevenTV/chatterino7";
+        changelog = "https://github.com/SevenTV/chatterino7/blob/${finalAttrs.src.rev}/CHANGELOG.c7.md";
+        license = lib.licenses.mit;
+        platforms = lib.platforms.unix;
+        maintainers = with lib.maintainers; [ marie ];
+      };
+    }
+  )
