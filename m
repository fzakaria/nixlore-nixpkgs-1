From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin.file_cmds: fix build
Date: Wed, 07 Aug 2024 23:28:26 +0000
Message-ID: <333110.patch.3641b6f07ca2@nixpkgs.nixlore.dev>
In-Reply-To: <333110@nixpkgs.nixlore.dev>
References: <333110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333110/commits/3641b6f07ca2d36d86a303e53ea8ce5ad48183fa
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do so by demoting some errors back to warnings.

First failure per Hydra is somewhere in 2e168971..b1cc48b9.
---
 .../darwin/apple-source-releases/file_cmds/default.nix          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/file_cmds/default.nix b/pkgs/os-specific/darwin/apple-source-releases/file_cmds/default.nix
index 8d44cc86194f..1903783b99e4 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/file_cmds/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/file_cmds/default.nix
@@ -19,7 +19,7 @@ appleDerivation {
 
   # Workaround build failure on -fno-common toolchains:
   #   duplicate symbol '_chdname' in: ar_io.o tty_subs.o
-  env.NIX_CFLAGS_COMPILE = "-fcommon";
+  env.NIX_CFLAGS_COMPILE = "-fcommon -Wno-error=deprecated-non-prototype -Wno-error=unused-but-set-variable";
 
   # temporary install phase until xcodebuild has "install" support
   installPhase = ''
