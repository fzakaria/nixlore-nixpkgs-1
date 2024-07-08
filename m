From: "wskeele" <wskeele@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duplicity: Add paramiko optional dependency 'invoke' to pythonPath
Date: Mon, 08 Jul 2024 14:20:23 +0000
Message-ID: <325556.patch.c035424c74f7@nixpkgs.nixlore.dev>
In-Reply-To: <325556@nixpkgs.nixlore.dev>
References: <325556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325556/commits/c035424c74f744dfe36b652fcdb12ad4445ce9f0
X-GitHub-Login: wskeele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #325551
---
 pkgs/tools/backup/duplicity/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/backup/duplicity/default.nix b/pkgs/tools/backup/duplicity/default.nix
index fd5c7c60f0c9..169b143fbe81 100644
--- a/pkgs/tools/backup/duplicity/default.nix
+++ b/pkgs/tools/backup/duplicity/default.nix
@@ -84,7 +84,7 @@ let self = python3.pkgs.buildPythonApplication rec {
     pycrypto
     pydrive2
     future
-  ];
+  ] ++ paramiko.optional-dependencies.invoke;
 
   nativeCheckInputs = [
     gnupg # Add 'gpg' to PATH.
