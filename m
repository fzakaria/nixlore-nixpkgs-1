From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] xonsh-unwrapped: add passthru.updateScript
Date: Sat, 20 Jan 2024 15:56:22 +0000
Message-ID: <282368.patch.bbae49d96057@nixpkgs.nixlore.dev>
In-Reply-To: <282368@nixpkgs.nixlore.dev>
References: <282368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282368/commits/bbae49d96057e604f76017114aaff31bebc638cc
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/xonsh/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/shells/xonsh/default.nix b/pkgs/shells/xonsh/default.nix
index 67896d83632d..f7f731b4bd57 100644
--- a/pkgs/shells/xonsh/default.nix
+++ b/pkgs/shells/xonsh/default.nix
@@ -4,6 +4,7 @@
 , glibcLocales
 , coreutils
 , git
+, gitUpdater
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -84,5 +85,6 @@ python3.pkgs.buildPythonApplication rec {
   passthru = {
     shellPath = "/bin/xonsh";
     python = python3;
+    updateScript = gitUpdater { };
   };
 }
