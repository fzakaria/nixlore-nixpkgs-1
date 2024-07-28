From: "pinage404" <pinage404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] vscode-runner: fail if no change is made
Date: Sun, 28 Jul 2024 14:18:22 +0000
Message-ID: <330659.patch.e475c018058d@nixpkgs.nixlore.dev>
In-Reply-To: <330659@nixpkgs.nixlore.dev>
References: <330659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330659/commits/e475c018058dc664a17b72f62dae3e8124c29268
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vs/vscode-runner/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vs/vscode-runner/package.nix b/pkgs/by-name/vs/vscode-runner/package.nix
index db1f06080c0c..6c0e1b88bff8 100644
--- a/pkgs/by-name/vs/vscode-runner/package.nix
+++ b/pkgs/by-name/vs/vscode-runner/package.nix
@@ -35,7 +35,7 @@ buildDartApplication {
 
   postInstall = ''
     substituteInPlace ./package/codes.merritt.vscode_runner.service \
-      --replace "Exec=" "Exec=$out/bin/vscode_runner"
+      --replace-fail "Exec=" "Exec=$out/bin/vscode_runner"
     install -D \
       ./package/codes.merritt.vscode_runner.service \
       $out/share/dbus-1/services/codes.merritt.vscode_runner.service
