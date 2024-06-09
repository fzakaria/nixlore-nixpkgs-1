From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xonsh: expose unwrapped
Date: Sun, 09 Jun 2024 22:13:31 +0000
Message-ID: <318636.patch.8ea43a948934@nixpkgs.nixlore.dev>
In-Reply-To: <318636@nixpkgs.nixlore.dev>
References: <318636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318636/commits/8ea43a9489341210e2fa6364ddef8017f88460a4
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently it is impossible to import xonsh into python for e.g. language
servers to be able to get completion for it, or otherwise treat it as a
python lib. We aren't sure why the unwrapped derivation was made
inaccessible, but it's definitely a problem.

(cherry picked from commit faae3de3d4b15bf0c0eea49cf3d3a155c7b1efc3)
---
 pkgs/by-name/xo/xonsh/package.nix | 3 ++-
 pkgs/top-level/aliases.nix        | 2 +-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xo/xonsh/package.nix b/pkgs/by-name/xo/xonsh/package.nix
index 1882a3096635..de199ff4bc05 100644
--- a/pkgs/by-name/xo/xonsh/package.nix
+++ b/pkgs/by-name/xo/xonsh/package.nix
@@ -14,7 +14,8 @@ let
 in
 runCommand "xonsh-${xonsh-unwrapped.version}"
 {
-  inherit (xonsh-unwrapped) pname version meta passthru;
+  inherit (xonsh-unwrapped) pname version meta;
+  passthru = xonsh-unwrapped.passthru // { unwrapped = xonsh-unwrapped; };
 } ''
   mkdir -p $out/bin
   for bin in ${lib.getBin xonsh-unwrapped}/bin/*; do
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 91615e946f3a..a6663e87b644 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1375,7 +1375,7 @@ mapAliases ({
   xineLib = xine-lib; # Added 2021-04-27
   xineUI = xine-ui; # Added 2021-04-27
   xmlada = gnatPackages.xmlada; # Added 2024-02-25
-  xonsh-unwrapped = throw "'xonsh-unwrapped' was incorporated into xonsh code; call xonsh directly instead."; # Added 2024-01-20
+  xonsh-unwrapped = xonsh.passthru.unwrapped;
   xtrt = throw "xtrt has been removed due to being abandoned"; # Added 2023-05-25
   xulrunner = firefox-unwrapped; # Added 2023-11-03
   xvfb_run = xvfb-run; # Added 2021-05-07
