From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vaultwarden.web-vault: unbreak on aarch64
Date: Sun, 14 Jul 2024 05:44:34 +0000
Message-ID: <327019.patch.51c8947b456e@nixpkgs.nixlore.dev>
In-Reply-To: <327019@nixpkgs.nixlore.dev>
References: <327019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327019/commits/51c8947b456e7d09e98a0afb2175f1025e5dfa63
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before it failed like:

ModuleNotFoundError: No module named 'distutils'
gyp ERR! configure error
gyp` failed with exit code: 1
gyp/lib/configure.js:325:16)
gyp ERR! stack     at ChildProcess.emit (node:events:519:28)
gyp ERR! stack     at ChildProcess._handle.onexit (node:internal/child_process:294:12)
gyp ERR! System Linux 6.6.32-hardened1
gyp.js" "rebuild"
gyp ERR! cwd /build/source/node_modules/@microsoft/signalr/node_modules/utf-8-validate
gyp ERR! node -v v20.14.0
gyp -v v9.4.1
gyp ERR! not ok
---
 pkgs/tools/security/vaultwarden/webvault.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/vaultwarden/webvault.nix b/pkgs/tools/security/vaultwarden/webvault.nix
index f9b0915d3ff6..d777fd70006b 100644
--- a/pkgs/tools/security/vaultwarden/webvault.nix
+++ b/pkgs/tools/security/vaultwarden/webvault.nix
@@ -3,7 +3,7 @@
 , fetchFromGitHub
 , git
 , nixosTests
-, python3
+, python311
 , vaultwarden
 }:
 
@@ -37,7 +37,8 @@ in buildNpmPackage rec {
   '';
 
   nativeBuildInputs = [
-    python3
+    # signalr through gyp wants to import distutils
+    python311
   ];
 
   makeCacheWritable = true;
