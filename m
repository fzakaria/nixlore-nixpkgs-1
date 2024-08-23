From: "oluceps" <i@oluceps.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] materialgram: init at 5.4.1.1
Date: Fri, 23 Aug 2024 00:51:51 +0000
Message-ID: <336654.patch.9e2357e0dfc4@nixpkgs.nixlore.dev>
In-Reply-To: <336654@nixpkgs.nixlore.dev>
References: <336654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336654/commits/9e2357e0dfc40f560375632875955fa9db4deb71
X-GitHub-Login: Jahn16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: duvetfall <gh@myxa.me>
Co-authored-by: Kamilla 'ova <me@kamillaova.dev>
---
 pkgs/by-name/ma/materialgram/package.nix | 34 ++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/ma/materialgram/package.nix

diff --git a/pkgs/by-name/ma/materialgram/package.nix b/pkgs/by-name/ma/materialgram/package.nix
new file mode 100644
index 000000000000..8ecbc725601f
--- /dev/null
+++ b/pkgs/by-name/ma/materialgram/package.nix
@@ -0,0 +1,34 @@
+{
+  telegram-desktop,
+  lib,
+  fetchFromGitHub,
+}:
+telegram-desktop.overrideAttrs (
+  finalAttrs: previousAttrs: {
+    pname = "materialgram";
+    version = "5.4.1.1";
+
+    src = fetchFromGitHub {
+      owner = "kukuruzka165";
+      repo = "materialgram";
+      rev = "refs/tags/v${finalAttrs.version}";
+      fetchSubmodules = true;
+      hash = "sha256-enA/8mIXcRTPGyZFgZ5Wg4fWq4fD4rtjH7bm/32FZaE";
+    };
+
+    meta = previousAttrs.meta // {
+      description = "Telegram Desktop fork with material icons and some improvements";
+      longDescription = ''
+        Telegram Desktop fork with Material Design and other improvements,
+        which is based on the Telegram API and the MTProto secure protocol.
+      '';
+      homepage = "https://kukuruzka165.github.io/materialgram/";
+      changelog = "https://github.com/kukuruzka165/materialgram/releases/tag/v${finalAttrs.version}";
+      maintainers = with lib.maintainers; [
+        oluceps
+        aleksana
+      ];
+      mainProgram = "materialgram";
+    };
+  }
+)
