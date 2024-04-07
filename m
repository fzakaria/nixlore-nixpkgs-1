From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Reapply "xonsh: set dontWrapPythonPrograms"
Date: Sun, 07 Apr 2024 16:27:07 +0000
Message-ID: <302385.patch.822a43d80073@nixpkgs.nixlore.dev>
In-Reply-To: <302385@nixpkgs.nixlore.dev>
References: <302385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302385/commits/822a43d8007387bd1c84be957c17b8ef3433e722
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 57427d380d89e94f78ca734945ebaff76a803148.
---
 pkgs/by-name/xo/xonsh/unwrapped.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/xo/xonsh/unwrapped.nix b/pkgs/by-name/xo/xonsh/unwrapped.nix
index e5b55efbf344..b0115dc247c4 100644
--- a/pkgs/by-name/xo/xonsh/unwrapped.nix
+++ b/pkgs/by-name/xo/xonsh/unwrapped.nix
@@ -90,6 +90,8 @@ python3.pkgs.buildPythonApplication {
     export HOME=$TMPDIR
   '';
 
+  dontWrapPythonPrograms = true;
+
   passthru = {
     shellPath = "/bin/xonsh";
     python = python3; # To the wrapper
