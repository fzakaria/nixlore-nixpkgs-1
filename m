From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox browserpass broken in unstable
Date: Sat, 21 Oct 2023 20:40:49 +0000
Message-ID: <262600.c1773916727@nixpkgs.nixlore.dev>
In-Reply-To: <262600@nixpkgs.nixlore.dev>
References: <262600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262600#issuecomment-1773916727
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You need to also remove pkgs.firefox from your environment.systemPackages in that case, and let the module add the overridden package.

I figured as much. For reference, here is the exact change I made to my config: https://github.com/aij/aij-nixos-config/commit/5151aba60fe81a30709346c4b2ba2605d4ed336b

And I get the `No such native application` error again.

Comparing the two wrapper scripts:

```diff
ivan@tobati:~$ diff -u /nix/store/1wrs7p403hvx1dw0pmz3pa3x07v3wrw0-firefox-118.0.1/bin/firefox /nix/store/rvwbg8ay3y1svszclxhcjjhla19crck6-firefox-118.0.1/bin/firefox
--- /nix/store/1wrs7p403hvx1dw0pmz3pa3x07v3wrw0-firefox-118.0.1/bin/firefox     1969-12-31 18:00:01.000000000 -0600
+++ /nix/store/rvwbg8ay3y1svszclxhcjjhla19crck6-firefox-118.0.1/bin/firefox     1969-12-31 18:00:01.000000000 -0600
@@ -218,14 +218,14 @@
 PATH=${PATH%':'}
 export PATH
 PATH=${PATH:+':'$PATH':'}
-if [[ $PATH != *':''/nix/store/1wrs7p403hvx1dw0pmz3pa3x07v3wrw0-firefox-118.0.1/bin'':'* ]]; then
-    PATH=$PATH'/nix/store/1wrs7p403hvx1dw0pmz3pa3x07v3wrw0-firefox-118.0.1/bin'
+if [[ $PATH != *':''/nix/store/rvwbg8ay3y1svszclxhcjjhla19crck6-firefox-118.0.1/bin'':'* ]]; then
+    PATH=$PATH'/nix/store/rvwbg8ay3y1svszclxhcjjhla19crck6-firefox-118.0.1/bin'
 fi
 PATH=${PATH#':'}
 PATH=${PATH%':'}
 export PATH
 export MOZ_APP_LAUNCHER='firefox'
-export MOZ_SYSTEM_DIR='/nix/store/1wrs7p403hvx1dw0pmz3pa3x07v3wrw0-firefox-118.0.1/lib/mozilla'
+export MOZ_SYSTEM_DIR='/nix/store/rvwbg8ay3y1svszclxhcjjhla19crck6-firefox-118.0.1/lib/mozilla'
 export MOZ_LEGACY_PROFILES='1'
 export MOZ_ALLOW_DOWNGRADE='1'
 XDG_DATA_DIRS=${XDG_DATA_DIRS:+':'$XDG_DATA_DIRS':'}
@@ -273,4 +273,4 @@
 XDG_DATA_DIRS=${XDG_DATA_DIRS#':'}
 XDG_DATA_DIRS=${XDG_DATA_DIRS%':'}
 export XDG_DATA_DIRS
-exec -a "/nix/store/1wrs7p403hvx1dw0pmz3pa3x07v3wrw0-firefox-118.0.1/bin/.firefox-wrapped" "/nix/store/1wrs7p403hvx1dw0pmz3pa3x07v3wrw0-firefox-118.0.1/bin/.firefox-wrapped"  "$@" 
+exec -a "/nix/store/rvwbg8ay3y1svszclxhcjjhla19crck6-firefox-118.0.1/bin/.firefox-wrapped" "/nix/store/rvwbg8ay3y1svszclxhcjjhla19crck6-firefox-118.0.1/bin/.firefox-wrapped"  "$@" 
```

```console
ivan@tobati:~$ ls -l /nix/store/1wrs7p403hvx1dw0pmz3pa3x07v3wrw0-firefox-118.0.1/lib/mozilla/native-messaging-hosts/ /nix/store/rvwbg8ay3y1svszclxhcjjhla19crck6-firefox-118.0.1/lib/mozilla/native-messaging-hosts/
/nix/store/1wrs7p403hvx1dw0pmz3pa3x07v3wrw0-firefox-118.0.1/lib/mozilla/native-messaging-hosts/:
total 1
lrwxrwxrwx 1 root root 131 Dec 31  1969 com.github.browserpass.native.json -> /nix/store/mnsaamj4grmzlvqqxmcwffzlih78y5hd-browserpass-3.1.0/lib/mozilla/native-messaging-hosts/com.github.browserpass.native.json

/nix/store/rvwbg8ay3y1svszclxhcjjhla19crck6-firefox-118.0.1/lib/mozilla/native-messaging-hosts/:
total 0
ivan@tobati:~$ 

```
