From: "Felix Uhl" <github@mail.felix-uhl.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] persepolis: refactor: re-enable checkPhase
Date: Sat, 02 Mar 2024 17:49:03 +0000
Message-ID: <292837.patch.cc0a9478d4aa@nixpkgs.nixlore.dev>
In-Reply-To: <292837@nixpkgs.nixlore.dev>
References: <292837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292837/commits/cc0a9478d4aae9ee0a83e091bef99282ba4703c8
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-Allow-building-on-darwin.patch       |  8 -------
 pkgs/tools/networking/persepolis/default.nix  | 22 ++++++++++++++-----
 2 files changed, 17 insertions(+), 13 deletions(-)

diff --git a/pkgs/tools/networking/persepolis/0001-Allow-building-on-darwin.patch b/pkgs/tools/networking/persepolis/0001-Allow-building-on-darwin.patch
index 4ddd18bbd468..46790103f3d1 100644
--- a/pkgs/tools/networking/persepolis/0001-Allow-building-on-darwin.patch
+++ b/pkgs/tools/networking/persepolis/0001-Allow-building-on-darwin.patch
@@ -23,14 +23,6 @@ index 985d28d..933f3df 100755
  
  # Checking dependencies!
  not_installed = ''
-@@ -100,6 +96,7 @@ else:
-     print('paplay is found!')
- 
- # sound-theme-freedesktop
-+notifications_path = ''
- if os_type == 'Linux':
-     notifications_path = '/usr/share/sounds/freedesktop/stereo/'
- elif os_type == 'FreeBSD' or os_type == 'OpenBSD':
 @@ -139,7 +136,7 @@ if sys.argv[1] == "test":
  
  DESCRIPTION = 'Persepolis Download Manager'
diff --git a/pkgs/tools/networking/persepolis/default.nix b/pkgs/tools/networking/persepolis/default.nix
index 09fbe59099d1..91be1b4da498 100644
--- a/pkgs/tools/networking/persepolis/default.nix
+++ b/pkgs/tools/networking/persepolis/default.nix
@@ -27,11 +27,8 @@ buildPythonApplication rec {
     sha256 = "sha256-2S6s/tWhI9RBFA26jkwxYTGeaok8S8zv/bY+Zr8TOak=";
   };
 
-  # see: https://github.com/persepolisdm/persepolis/blob/3.2.0/setup.py#L130
-  doCheck = false;
-
   # Make setup automatic
-  preBuild= ''
+  preBuild = ''
     substituteInPlace setup.py --replace "answer = input(" "answer = 'y'#"
   '';
 
@@ -45,8 +42,13 @@ buildPythonApplication rec {
   ];
 
   postPatch = ''
-    sed -i 's|/usr/share/sounds/freedesktop/stereo/|${sound-theme-freedesktop}/share/sounds/freedesktop/stereo/|' setup.py
     sed -i "s|'persepolis = persepolis.__main__'|'persepolis = persepolis.scripts.persepolis:main'|" setup.py
+
+    # Ensure dependencies with hard-coded FHS paths are properly detected
+    substituteInPlace setup.py --replace-fail "isdir(notifications_path)" "isdir('${sound-theme-freedesktop}/share/sounds/freedesktop')"
+
+    # Fix oversight in test script (can be removed once https://github.com/persepolisdm/persepolis/pull/942 is merged upstream)
+    substituteInPlace setup.py --replace-fail "sys.exit('0')" "sys.exit(0)"
   '';
 
   postInstall = ''
@@ -64,6 +66,16 @@ buildPythonApplication rec {
     "\${qtWrapperArgs[@]}"
   ];
 
+  # The presence of these dependencies is checked during setuptoolsCheckPhase,
+  # but apart from that, they're not required during build, only runtime
+  nativeCheckInputs = [
+    aria2
+    libnotify
+    pulseaudio
+    sound-theme-freedesktop
+    ffmpeg
+  ];
+
   propagatedBuildInputs = [
     pulseaudio
     psutil
