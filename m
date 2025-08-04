From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc4: init at 4.0.0-unstable-2024-12-06
Date: Mon, 04 Aug 2025 07:45:46 +0000
Message-ID: <362352.c3149492668@nixpkgs.nixlore.dev>
In-Reply-To: <362352@nixpkgs.nixlore.dev>
References: <362352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362352#issuecomment-3149492668
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the pkg with:

```diff
diff --git a/pkgs/by-name/vl/vlc4/package.nix b/pkgs/by-name/vl/vlc4/package.nix
index 03957ff0a9d5..7a547be506ea 100644
--- a/pkgs/by-name/vl/vlc4/package.nix
+++ b/pkgs/by-name/vl/vlc4/package.nix
@@ -120,14 +120,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vlc4";
-  version = "4.0.0-unstable-2024-12-29";
+  version = "4.0.0-unstable-2025-07-30";

   src = fetchFromGitLab {
     owner = "videolan";
     repo = "vlc";
-    rev = "dc430c6528d805ad57b6c2b1bd6a746ef2de12a8";
+    rev = "7c5cd6e7361fac223232b5d949c6cf27945c219e";
     domain = "code.videolan.org";
-    hash = "sha256-5RTQrWaJHL+whq+WOuW5+9XHrF6jayjWJtKusPNNnhU=";
+    hash = "sha256-+Stm2/VacgXOlux48Wi2ss/OPQjhU0odQTJ6XbGIRyw=";
   };

```

but when I run it it (on wayland fwiw) I get:

```
❯ ./result/bin/vlc
VLC media player 4.0.0-dev Otto Chriek (revision 7c5cd6e7361fac223232b5d949c6cf27945c219e)
[000000000116daf0] main libvlc: Running vlc with the default interface. Use 'cvlc' to use vlc without interface.
[00000000013eeef0] [qt] qt generic error: qml loading No such file or directory qrc:/qt/qml/VLC/MainInterface/MainInterface.qml:4294967295
[00000000013eeef0] [qt] qt generic error: Install missing modules using your packaging tool
[00000000013eeef0] [qt] qt generic: not running an X11 platform
[00000000013eeef0] [qt] qt generic error: qml loading No such file or directory qrc:/qt/qml/VLC/MainInterface/MainInterface.qml:4294967295
[00000000013eeef0] [qt] qt generic error: Install missing modules using your packaging tool
[00000000013eeef0] [qt] qt generic error: no suitable compositor found
[00000000013eeef0] [qt] qt generic error: unable to create main interface
[0000000001280e80] skins2 interface error: cannot instantiate dialogs provider
Remote control interface initialized. Type `help' for help.
```
