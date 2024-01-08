From: "Felix Leitz" <felix.leitz@active-group.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mattermost-desktop gitlab sso login fix.
Date: Mon, 08 Jan 2024 17:31:42 +0000
Message-ID: <279645.patch.36f57efd8206@nixpkgs.nixlore.dev>
In-Reply-To: <279645@nixpkgs.nixlore.dev>
References: <279645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279645/commits/36f57efd82062a44f420d97ddb02b0bf3853ecfe
X-GitHub-Login: lzszt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mattermost-desktop/default.nix                   |  2 ++
 .../instant-messengers/mattermost-desktop/exec.patch | 12 ++++++++++++
 .../mattermost-desktop/mime-type.patch               | 12 ++++++++++++
 3 files changed, 26 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/mattermost-desktop/exec.patch
 create mode 100644 pkgs/applications/networking/instant-messengers/mattermost-desktop/mime-type.patch

diff --git a/pkgs/applications/networking/instant-messengers/mattermost-desktop/default.nix b/pkgs/applications/networking/instant-messengers/mattermost-desktop/default.nix
index 56bc542d4206..3b054bd2318a 100644
--- a/pkgs/applications/networking/instant-messengers/mattermost-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/mattermost-desktop/default.nix
@@ -31,6 +31,8 @@ stdenv.mkDerivation {
 
   src = fetchurl (srcs."${system}" or (throw "Unsupported system ${system}"));
 
+  patches = [ ./mime-type.patch ./exec.patch ];
+
   nativeBuildInputs = [ makeWrapper ];
 
   installPhase = ''
diff --git a/pkgs/applications/networking/instant-messengers/mattermost-desktop/exec.patch b/pkgs/applications/networking/instant-messengers/mattermost-desktop/exec.patch
new file mode 100644
index 000000000000..87d85e423d5a
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/mattermost-desktop/exec.patch
@@ -0,0 +1,12 @@
+diff --git a/src/assets/linux/create_desktop_file.sh b/src/assets/linux/create_desktop_file.sh
+index dd9cf292..636c5ed3 100755
+--- a/create_desktop_file.sh
++++ b/create_desktop_file.sh
+@@ -9,7 +9,7 @@ cat <<EOS > Mattermost.desktop
+ [Desktop Entry]
+ Name=Mattermost
+ Comment=Mattermost Desktop application for Linux
+-Exec="${FULL_PATH}/mattermost-desktop"
++Exec=${FULL_PATH}/mattermost-desktop %U
+ Terminal=false
+ Type=Application
diff --git a/pkgs/applications/networking/instant-messengers/mattermost-desktop/mime-type.patch b/pkgs/applications/networking/instant-messengers/mattermost-desktop/mime-type.patch
new file mode 100644
index 000000000000..0537971f67de
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/mattermost-desktop/mime-type.patch
@@ -0,0 +1,12 @@
+diff --git a/src/assets/linux/create_desktop_file.sh b/src/assets/linux/create_desktop_file.sh
+index 63aabe8b..dd9cf292 100755
+--- a/create_desktop_file.sh
++++ b/create_desktop_file.sh
+@@ -12,6 +12,7 @@ Comment=Mattermost Desktop application for Linux
+ Exec="${FULL_PATH}/mattermost-desktop" %U
+ Terminal=false
+ Type=Application
++MimeType=x-scheme-handler/mattermost-dev
+ Icon=${FULL_PATH}/app_icon.png
+ Categories=Network;InstantMessaging;
+ EOS
