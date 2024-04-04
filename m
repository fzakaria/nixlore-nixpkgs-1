From: "SamLukeYes" <samlukeyes123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "xonsh: set dontWrapPythonPrograms"
Date: Thu, 04 Apr 2024 06:17:04 +0000
Message-ID: <301449.patch.57427d380d89@nixpkgs.nixlore.dev>
In-Reply-To: <301449@nixpkgs.nixlore.dev>
References: <301449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301449/commits/57427d380d89e94f78ca734945ebaff76a803148
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit b6403710df19244480866612437f434601491311.
---
 pkgs/by-name/xo/xonsh/unwrapped.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/xo/xonsh/unwrapped.nix b/pkgs/by-name/xo/xonsh/unwrapped.nix
index b0115dc247c4..e5b55efbf344 100644
--- a/pkgs/by-name/xo/xonsh/unwrapped.nix
+++ b/pkgs/by-name/xo/xonsh/unwrapped.nix
@@ -90,8 +90,6 @@ python3.pkgs.buildPythonApplication {
     export HOME=$TMPDIR
   '';
 
-  dontWrapPythonPrograms = true;
-
   passthru = {
     shellPath = "/bin/xonsh";
     python = python3; # To the wrapper
