From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotube: 3.7.1 -> 3.8.0
Date: Sun, 08 Sep 2024 11:10:59 +0000
Message-ID: <339705.r2288510602@nixpkgs.nixlore.dev>
In-Reply-To: <339705@nixpkgs.nixlore.dev>
References: <339705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339705#pullrequestreview-2288510602
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I tried reducing the changes made to the app and I found that I only needed to add `webkitgtk_4_1` `libsoup_3` and `gtk3` to the `buildInputs`. Also, `libsecret` could be removed since it's probably propagated by one of the new dependencies.

None of the changes made to the call of `makeWrapper` were necessary in my experience.

Also, the hash for the darwin source was not valid.
I had to regenerate the hash by running `nix-build -A pkgsCross.x86_64-darwin.spotube.src`. Did upstream change the file? I'm not sure.

Please do explain why you added all those other dependencies, as I might be missing something here.

This is the minimal working diff I came up with:
```patch
diff --git a/pkgs/by-name/sp/spotube/package.nix b/pkgs/by-name/sp/spotube/package.nix
index f2f9cbc23d27..bfeade5ef044 100644
--- a/pkgs/by-name/sp/spotube/package.nix
+++ b/pkgs/by-name/sp/spotube/package.nix
@@ -10,16 +10,18 @@
   undmg,
   wrapGAppsHook3,

+  gtk3,
   libappindicator,
   libnotify,
-  libsecret,
+  libsoup_3,
   mpv-unwrapped,
+  webkitgtk_4_1,
   xdg-user-dirs,
 }:

 let
   pname = "spotube";
-  version = "3.7.1";
+  version = "3.8.0";

   meta = {
     description = "Open source, cross-platform Spotify client compatible across multiple platforms";
@@ -53,7 +55,7 @@ let

     src = fetchArtifact {
       filename = "Spotube-macos-universal.dmg";
-      hash = "sha256-EYgjVXO/ztIsVYzEHe14YgXbQTclQIht9Qqr8ewHU8w=";
+      hash = "sha256-qQDbGRnia8JAclm2AgT2FCxhYS6WoNuDWIMbG76pDB0=";
     };

     sourceRoot = ".";
@@ -77,7 +79,7 @@ let

     src = fetchArtifact {
       filename = "Spotube-linux-x86_64.deb";
-      hash = "sha256-JKp2RMYNfdBzywqlBpTaHL1iD+E71EL8xY+nzkdA3us=";
+      hash = "sha256-xgwHRaFeQ182kRhUzCEvMx56WyPnHu8aCDyQ5wzVKRw=";
     };

     nativeBuildInputs = [
@@ -88,10 +90,12 @@ let
     ];

     buildInputs = [
+      gtk3
       libappindicator
       libnotify
-      libsecret
+      libsoup_3
       mpv-unwrapped
+      webkitgtk_4_1
     ];

     dontWrapGApps = true;
```
