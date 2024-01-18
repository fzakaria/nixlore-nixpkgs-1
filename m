From: "Naser Aleisa" <aleisa.naser@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cage: document the default working directory
Date: Thu, 18 Jan 2024 04:50:28 +0000
Message-ID: <281681.patch.00bcf40e60c2@nixpkgs.nixlore.dev>
In-Reply-To: <281681@nixpkgs.nixlore.dev>
References: <281681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281681/commits/00bcf40e60c2482c7544d073355fbc3b27294afd
X-GitHub-Login: thenbe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most apps do not expect to be run from the system's root directory `/`. This PR
notifies users that the default working directory is `/`, and provides an
example for how to change that.

The motivation behind this PR is to avoid issues like
https://github.com/NixOS/nixpkgs/issues/229235#issuecomment-1891060190 and
https://github.com/NixOS/nixpkgs/issues/229235#issuecomment-1897512848. The
reason users need to be aware is to mitigate errors that are difficult to
diagnose, as they may (a) not be immediately attributable to the working
directory being the cause and (b) may only happen at certain events during
runtime.
---
 nixos/modules/services/wayland/cage.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/wayland/cage.nix b/nixos/modules/services/wayland/cage.nix
index cf4c0798cd48..fc6e9de35416 100644
--- a/nixos/modules/services/wayland/cage.nix
+++ b/nixos/modules/services/wayland/cage.nix
@@ -36,8 +36,18 @@ in {
     type = types.path;
     default = "${pkgs.xterm}/bin/xterm";
     defaultText = literalExpression ''"''${pkgs.xterm}/bin/xterm"'';
+    example = literalExpression ''
+      pkgs.writeShellScript "cage-program" '''
+        cd /home/''${user}
+        exec ''${pkgs.xterm}/bin/xterm
+      ''';
+    '';
     description = lib.mdDoc ''
       Program to run in cage.
+
+      By default, the program's working directory will be `/`. Since `/` is
+      owned by root, consider setting a more permissive directory to mitigate
+      permission issues.
     '';
   };
 
