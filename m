From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyphenDicts: deprecate phases
Date: Sun, 04 Aug 2024 16:14:21 +0000
Message-ID: <332281.patch.4dbfb8efc93b@nixpkgs.nixlore.dev>
In-Reply-To: <332281@nixpkgs.nixlore.dev>
References: <332281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332281/commits/4dbfb8efc93bd3e18130151945cba487395d9237
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/hyphen/dictionaries.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/hyphen/dictionaries.nix b/pkgs/development/libraries/hyphen/dictionaries.nix
index dcaa7f062a6a..49d314095c57 100644
--- a/pkgs/development/libraries/hyphen/dictionaries.nix
+++ b/pkgs/development/libraries/hyphen/dictionaries.nix
@@ -25,7 +25,7 @@ let
         maintainers = with maintainers; [ theCapypara ];
         platforms = platforms.all;
       };
-      phases = [ "unpackPhase" "installPhase" ];
+      dontBuild = true;
       installPhase = ''
         runHook preInstall
         cd $src/${subdir}
