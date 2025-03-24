From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/top-level/packages-config.nix: drop `zeroadPackages`
Date: Mon, 24 Mar 2025 06:25:07 +0000
Message-ID: <392639.patch.8fecf4c3047b@nixpkgs.nixlore.dev>
In-Reply-To: <392639@nixpkgs.nixlore.dev>
References: <392639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392639/commits/8fecf4c3047b05695e2ff7edace2fca410339a59
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the evaluation of package list
with aliases disabled fails as:

    INFO: Failed running ["nix-env", "-qa", "--json", "--arg", "config", "import <nixpkgs/pkgs/top-level/packages-config.nix>", "--option", "build-users-group", "\"\"", "-I", "nixpkgs=~/n", "-f", "~/n"]: ExitStatus(unix_wait_status(256))
    INFO: err> error:
    INFO: err>        … while evaluating the attribute 'zeroadPackages'
    INFO: err>        … in the left operand of the update (//) operator
    INFO: err>          at lib/attrsets.nix:2075:11:
    INFO: err>          2074|     attrs:
    INFO: err>          2075|     attrs // { recurseForDerivations = true; };
    INFO: err>              |           ^
    INFO: err>          2076|
    INFO: err>        error: attribute 'zeroadPackages' missing
    INFO: err>        at pkgs/top-level/packages-config.nix:29:9:
    INFO: err>            28|         zabbix60
    INFO: err>            29|         zeroadPackages
    INFO: err>              |         ^
    INFO: err>            30|         ;
---
 pkgs/top-level/packages-config.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/packages-config.nix b/pkgs/top-level/packages-config.nix
index c22ec05b724a..8c8d1686c70d 100644
--- a/pkgs/top-level/packages-config.nix
+++ b/pkgs/top-level/packages-config.nix
@@ -26,7 +26,6 @@
         sourceHanPackages
         zabbix50
         zabbix60
-        zeroadPackages
         ;
 
       # Make sure haskell.compiler is included, so alternative GHC versions show up,
