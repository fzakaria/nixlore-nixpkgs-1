From: "C0D3-M4513R" <C0D3-M4513R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mixxx: add wrapGAppsHook3 to fix file dialog
Date: Fri, 03 May 2024 16:50:58 +0000
Message-ID: <308757.c2093390263@nixpkgs.nixlore.dev>
In-Reply-To: <308757@nixpkgs.nixlore.dev>
References: <308757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308757#issuecomment-2093390263
X-GitHub-Login: C0D3-M4513R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please use `dontWrapGApps = true` and append `${gappsWrapperArgs[@]}` to `qtWrapperArgs` in `preFixup`. Also you should use `wrapGAppsHook3` from now on (this is changed in last staging-next)

I tried the following, but it did not seem to work, so I do not really know how you want me to edit the pr.
```diff
diff --git a/pkgs/applications/audio/mixxx/default.nix b/pkgs/applications/audio/mixxx/default.nix
index 9ac60bc1882a..18bc282298f7 100644
--- a/pkgs/applications/audio/mixxx/default.nix
+++ b/pkgs/applications/audio/mixxx/default.nix
@@ -52,7 +52,7 @@
 , upower
 , vamp-plugin-sdk
 , wavpack
-, wrapGAppsHook
+, wrapGAppsHook3
 }:
 
 mkDerivation rec {
@@ -66,7 +66,9 @@ mkDerivation rec {
     hash = "sha256-JSWUzerm7D6AKq6g/9eRrt3EE2movRdM+VLUg07sLHo=";
   };
 
-  nativeBuildInputs = [ cmake pkg-config wrapGAppsHook ];
+  nativeBuildInputs = [ cmake pkg-config wrapGAppsHook3 ];
+  
+  dontWrapGApps = true;
 
   buildInputs = [
     chromaprint
@@ -119,9 +121,9 @@ mkDerivation rec {
     wavpack
   ];
 
-  qtWrapperArgs = [
-    "--set LOCALE_ARCHIVE ${glibcLocales}/lib/locale/locale-archive"
-  ];
+  preFixup=''
+    qtWrapperArgs+=("--set LOCALE_ARCHIVE ''${glibcLocales}/lib/locale/locale-archive" "''${gappsWrapperArgs[@]}")
+  '';
 
   # mixxx installs udev rules to DATADIR instead of SYSCONFDIR
   # let's disable this and install udev rules manually via postInstall
```
```
error: builder for '/nix/store/qgmhif4b10cwg9i16lbcimlf7ryzpb19-mixxx-2.4.0.drv' failed with exit code 1;
       last 10 log lines:
       > Running phase: glibPreFixupPhase
       > Running phase: gappsWrapperArgsHook
       > Running phase: dropIconThemeCache
       > Running phase: qtOwnPathsHook
       > Running phase: dropIconThemeCache
       > Running phase: fixupPhase
       > wrapping Qt applications in /nix/store/9dm6dhiqdnp1rg3i019hnhmyz2f7x3b4-mixxx-2.4.0/bin /nix/store/9dm6dhiqdnp1rg3i019hnhmyz2f7x3b4-mixxx-2.4.0/sbin /nix/store/9dm6dhiqdnp1rg3i019hnhmyz2f7x3b4-mixxx-2.4.0/libexec /nix/store/9dm6dhiqdnp1rg3i019hnhmyz2f7x3b4-mixxx-2.4.0/Applications
       > wrapping /nix/store/9dm6dhiqdnp1rg3i019hnhmyz2f7x3b4-mixxx-2.4.0/bin/mixxx
       > <stdin>: In function 'main':
       > <stdin>:31:6: error: #error makeCWrapper: Unknown argument --set LOCALE_ARCHIVE /lib/locale/locale-archive
       For full logs, run 'nix log /nix/store/qgmhif4b10cwg9i16lbcimlf7ryzpb19-mixxx-2.4.0.drv'.
error: 1 dependencies of derivation '/nix/store/nrkppgmqncmykdfm2jp41kbl8bb64cxf-review-shell.drv' failed to build
1 package failed to build:
mixxx
```
