From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_mesonEmulatorHook:_don=E2=80=99t_use_`lib.escapeShe?= =?utf-8?q?llArg`?=
Date: Fri, 23 Aug 2024 23:28:55 +0000
Message-ID: <336890.patch.a4120fcd056a@nixpkgs.nixlore.dev>
In-Reply-To: <336890@nixpkgs.nixlore.dev>
References: <336890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336890/commits/a4120fcd056a6962c409cdc5272444af016c30d7
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs to be a single‐quoted string; #333744 broke this incorrect
use. Hyrum’s law strikes again!
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ddd67b78e16a..2acdb44ffbbf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5674,7 +5674,7 @@ with pkgs;
         substitutions = {
           crossFile = writeText "cross-file.conf" ''
               [binaries]
-              exe_wrapper = ${lib.escapeShellArg (stdenv.targetPlatform.emulator pkgs)}
+              exe_wrapper = '${lib.escape [ "'" "\\" ] (stdenv.targetPlatform.emulator pkgs)}'
             '';
         };
       }
