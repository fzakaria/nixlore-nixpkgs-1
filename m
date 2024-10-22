From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] teams-for-linux: add versionCheckProgramArg
Date: Tue, 22 Oct 2024 14:33:14 +0000
Message-ID: <350497.patch.edbaf29b2ae0@nixpkgs.nixlore.dev>
In-Reply-To: <350497@nixpkgs.nixlore.dev>
References: <350497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350497/commits/edbaf29b2ae0e34bdc92df725454975c00358094
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't waste time calling --help
---
 pkgs/by-name/te/teams-for-linux/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/te/teams-for-linux/package.nix b/pkgs/by-name/te/teams-for-linux/package.nix
index fd30eb96dde8..5150860c7a8c 100644
--- a/pkgs/by-name/te/teams-for-linux/package.nix
+++ b/pkgs/by-name/te/teams-for-linux/package.nix
@@ -109,6 +109,8 @@ buildNpmPackage rec {
 
   passthru.updateScript = nix-update-script { };
 
+  versionCheckProgramArg = [ "--version" ];
+
   meta = {
     description = "Unofficial Microsoft Teams client for Linux";
     mainProgram = "teams-for-linux";
