From: "Ross MacLeod" <ross@vitalbio.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix #396993 by tracking the new minified name of the `ServerTransferFailed` status code
Date: Tue, 08 Apr 2025 03:33:03 +0000
Message-ID: <396994.patch.577417344339@nixpkgs.nixlore.dev>
In-Reply-To: <396994@nixpkgs.nixlore.dev>
References: <396994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396994/commits/577417344339acac020744052a86f4d112c83e2f
X-GitHub-Login: Dridus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/ms-vscode-remote.remote-ssh/default.nix   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/ms-vscode-remote.remote-ssh/default.nix b/pkgs/applications/editors/vscode/extensions/ms-vscode-remote.remote-ssh/default.nix
index 024c4e5237ed..d907354e073f 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-vscode-remote.remote-ssh/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-vscode-remote.remote-ssh/default.nix
@@ -61,7 +61,7 @@ let
 
     if ! nodeVersion=$($serverNode -v); then
       echo "Unable to fix Node binary, quitting"
-      fail_with_exitcode ''${o.InstallExitCode.ServerTransferFailed}
+      fail_with_exitcode ''${f.UnifiedStatusCode.ServerTransferFailed}
     fi
 
     ${lib.optionalString useLocalExtensions ''
