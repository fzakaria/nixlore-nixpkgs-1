From: "pinage404" <pinage404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] vscode-runner: remove unneeded sqlite
Date: Sun, 28 Jul 2024 14:18:23 +0000
Message-ID: <330659.patch.5fb76dabf818@nixpkgs.nixlore.dev>
In-Reply-To: <330659@nixpkgs.nixlore.dev>
References: <330659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330659/commits/5fb76dabf818ef4fb4b9efa863f02801620b9764
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vs/vscode-runner/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/vs/vscode-runner/package.nix b/pkgs/by-name/vs/vscode-runner/package.nix
index 6c0e1b88bff8..2ab44d8c26bc 100644
--- a/pkgs/by-name/vs/vscode-runner/package.nix
+++ b/pkgs/by-name/vs/vscode-runner/package.nix
@@ -2,7 +2,6 @@
   lib,
   fetchFromGitHub,
   buildDartApplication,
-  sqlite,
   kdePackages,
 }:
 
@@ -28,11 +27,6 @@ buildDartApplication {
     "bin/vscode_runner" = "bin/vscode_runner.dart";
   };
 
-  preFixup = ''
-    wrapProgram $out/bin/vscode_runner \
-      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ sqlite ]}
-  '';
-
   postInstall = ''
     substituteInPlace ./package/codes.merritt.vscode_runner.service \
       --replace-fail "Exec=" "Exec=$out/bin/vscode_runner"
