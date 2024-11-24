From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pied: init at 0.3.0
Date: Sun, 24 Nov 2024 19:49:08 +0000
Message-ID: <357976.rc1855522238@nixpkgs.nixlore.dev>
In-Reply-To: <357976.rc1855443288@nixpkgs.nixlore.dev>
References: <357976@nixpkgs.nixlore.dev> <357976.rc1855443288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357976#discussion_r1855522238
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pied/package.nix b/pkgs/by-name/pi/pied/package.nix

Here's a patch file:
```patch
diff --git a/lib/main.dart b/lib/main.dart
index d677fc3..14c6fd9 100644
--- a/lib/main.dart
+++ b/lib/main.dart
@@ -52,9 +52,8 @@ class _MainPageState extends State<MainPage> {
 
   void checkForPiper() async {
     final Directory appDir = await getDataDir();
-    Directory piperDir = Directory(path.join(appDir.path, "piper"));
     setState(() {
-      piperPresent = piperDir.existsSync();
+      piperPresent = true;
       if (piperPresent) {
         title = "Voice Selection";
       }
diff --git a/lib/voice_selector.dart b/lib/voice_selector.dart
index 33944ed..66949e3 100644
--- a/lib/voice_selector.dart
+++ b/lib/voice_selector.dart
@@ -363,8 +363,7 @@ class _VoiceSelectorState extends State<VoiceSelector> {
                                           configString =
                                               configString.replaceAll(
                                                   "PIPER_PATH",
-                                                  path.join(appDir.path,
-                                                      "piper", "piper"));
+                                                  "piper");
                                           configString =
                                               configString.replaceAll(
                                                   "MODEL_PATH",
```
