From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wikiman: 2.13.2 -> 2.14.1
Date: Sun, 18 May 2025 00:05:11 +0000
Message-ID: <408203.patch.8b3268bae528@nixpkgs.nixlore.dev>
In-Reply-To: <408203@nixpkgs.nixlore.dev>
References: <408203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408203/commits/8b3268bae528fba2dd2ae41a14f1ac5653b20df2
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wikiman/fix-paths.patch | 14 +++++++-------
 pkgs/by-name/wi/wikiman/package.nix     |  4 ++--
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/wi/wikiman/fix-paths.patch b/pkgs/by-name/wi/wikiman/fix-paths.patch
index d5923accce7d..d4e291d2b9a3 100644
--- a/pkgs/by-name/wi/wikiman/fix-paths.patch
+++ b/pkgs/by-name/wi/wikiman/fix-paths.patch
@@ -1,8 +1,8 @@
 diff --git a/wikiman.sh b/wikiman.sh
-index 89a436e..adc6510 100755
+index 994c0b7..49bfc4b 100755
 --- a/wikiman.sh
 +++ b/wikiman.sh
-@@ -46,38 +46,7 @@ if printenv WIKIMAN_TUI_PREVIEW >/dev/null; then
+@@ -50,38 +50,7 @@ if printenv WIKIMAN_TUI_PREVIEW >/dev/null; then
  fi
  
  init() {
@@ -22,23 +22,23 @@ index 89a436e..adc6510 100755
 -		*)
 -			case "$(dirname "$(command -v wikiman)")" in
 -				"$HOME/bin"|"$HOME/.local/bin")
--					echo 'warning: unsupported installation path, using fallback for user install' 1>&2;
+-					>&2 echo 'warning: unsupported installation path, using fallback for user install' ;
 -					conf_sys_usr="$HOME/.local/share";
 -					conf_sys_etc="${XDG_CONFIG_HOME:-"$HOME/.config"}/wikiman";;
 -				'/bin'|'/sbin'|'/usr/bin'|'/usr/sbin')
--					echo 'warning: unsupported installation path, using fallback for Linux' 1>&2;
+-					>&2 echo 'warning: unsupported installation path, using fallback for Linux' ;
 -					conf_sys_usr='/usr';
 -					conf_sys_etc='/etc';;
 -				'/usr/local/bin'|'/usr/local/sbin')
--					echo 'warning: unsupported installation path, using fallback for BSD' 1>&2;
+-					>&2 echo 'warning: unsupported installation path, using fallback for BSD' ;
 -					conf_sys_usr='/usr/local';
 -					conf_sys_etc='/usr/local/etc';;
 -				*)
--					echo 'error: unsupported installation path - failed to establish fallback' 1>&2;
+-					>&2 echo 'error: unsupported installation path - failed to establish fallback' ;
 -					exit 5;;
 -			esac;;
 -	esac
-+	conf_sys_etc="/etc/xdg/wikiman/wikiman.conf"
++	conf_sys_etc="/etc"
  
  	export conf_sys_usr
  	export conf_sys_etc
diff --git a/pkgs/by-name/wi/wikiman/package.nix b/pkgs/by-name/wi/wikiman/package.nix
index 4d93ca8ee1c0..2c4a8daeea9b 100644
--- a/pkgs/by-name/wi/wikiman/package.nix
+++ b/pkgs/by-name/wi/wikiman/package.nix
@@ -15,13 +15,13 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "wikiman";
-  version = "2.13.2";
+  version = "2.14.1";
 
   src = fetchFromGitHub {
     owner = "filiparag";
     repo = "wikiman";
     tag = finalAttrs.version;
-    hash = "sha256-gk/9PVIRw9OQrdCSS+LcniXDYNcHUQUxZ2XGQCwpHaI=";
+    hash = "sha256-EvYMUHKFJhSFyoW85EEzI7q5OMGGe9c+A2JlkAoxt3o=";
   };
 
   patches = [ ./fix-paths.patch ];
