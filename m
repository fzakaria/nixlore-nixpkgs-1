From: "Sirio Balmelli" <sirio@b-ad.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aider-chat: add withPlaywright override
Date: Fri, 07 Mar 2025 08:40:31 +0000
Message-ID: <387822.patch.954cd0049f7e@nixpkgs.nixlore.dev>
In-Reply-To: <387822@nixpkgs.nixlore.dev>
References: <387822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387822/commits/954cd0049f7eedab46058ae21553f55e97f6e7d0
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sirio Balmelli <sirio@b-ad.ch>
---
 pkgs/by-name/ai/aider-chat/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ai/aider-chat/package.nix b/pkgs/by-name/ai/aider-chat/package.nix
index 56709c7076d9..2ed266af2905 100644
--- a/pkgs/by-name/ai/aider-chat/package.nix
+++ b/pkgs/by-name/ai/aider-chat/package.nix
@@ -1,3 +1,9 @@
-{ python3Packages }:
+{
+  python3Packages,
+  withPlaywright ? false,
+}:
 
-python3Packages.toPythonApplication python3Packages.aider-chat
+if withPlaywright then
+  python3Packages.toPythonApplication python3Packages.aider-chat.passthru.withPlaywright
+else
+  python3Packages.toPythonApplication python3Packages.aider-chat
