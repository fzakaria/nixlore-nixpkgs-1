From: "Chun Yu" <lamchunyu00@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] aider-chat: add optional dependencies for help and browser
Date: Wed, 26 Mar 2025 09:11:09 +0000
Message-ID: <393339.patch.9794620a5dd2@nixpkgs.nixlore.dev>
In-Reply-To: <393339@nixpkgs.nixlore.dev>
References: <393339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393339/commits/9794620a5dd2e6663c1c370aea367ce3defa9c27
X-GitHub-Login: gunbux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/aider-chat/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ai/aider-chat/package.nix b/pkgs/by-name/ai/aider-chat/package.nix
index 2ed266af2905..c34ab1173617 100644
--- a/pkgs/by-name/ai/aider-chat/package.nix
+++ b/pkgs/by-name/ai/aider-chat/package.nix
@@ -1,9 +1,18 @@
 {
   python3Packages,
   withPlaywright ? false,
+  withBrowser ? false,
+  withHelp ? false,
+  withOptional ? false,
 }:
 
 if withPlaywright then
   python3Packages.toPythonApplication python3Packages.aider-chat.passthru.withPlaywright
+else if withBrowser then
+  python3Packages.toPythonApplication python3Packages.aider-chat.passthru.withBrowser
+else if withHelp then
+  python3Packages.toPythonApplication python3Packages.aider-chat.passthru.withHelp
+else if withOptional then
+  python3Packages.toPythonApplication python3Packages.aider-chat.passthru.withOptional
 else
   python3Packages.toPythonApplication python3Packages.aider-chat
