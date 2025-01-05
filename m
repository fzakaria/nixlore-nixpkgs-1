From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] killerbee: remove unneeded temp home directory
Date: Sun, 05 Jan 2025 05:11:15 +0000
Message-ID: <371063.patch.8ff43d1c18bf@nixpkgs.nixlore.dev>
In-Reply-To: <371063@nixpkgs.nixlore.dev>
References: <371063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371063/commits/8ff43d1c18bfffd6f58a8e00eaea8701dc0ca2ec
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/killerbee/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/ki/killerbee/package.nix b/pkgs/by-name/ki/killerbee/package.nix
index 703c1ad0e2c6..75b40b64e875 100644
--- a/pkgs/by-name/ki/killerbee/package.nix
+++ b/pkgs/by-name/ki/killerbee/package.nix
@@ -28,10 +28,6 @@ python3.pkgs.buildPythonApplication rec {
     scapy
   ];
 
-  preBuild = ''
-    export HOME=$(mktemp -d)
-  '';
-
   pythonImportsCheck = [ "killerbee" ];
 
   meta = {
