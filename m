From: "Felix Leitz" <felix.leitz@active-group.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Updat MR to version 5.7.0
Date: Mon, 08 Jan 2024 17:31:44 +0000
Message-ID: <279645.patch.77cbb7003452@nixpkgs.nixlore.dev>
In-Reply-To: <279645@nixpkgs.nixlore.dev>
References: <279645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279645/commits/77cbb7003452cb201b512b2d608f419b50ae7fb7
X-GitHub-Login: lzszt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mattermost-desktop/default.nix                   |  2 +-
 .../instant-messengers/mattermost-desktop/exec.patch |  3 ++-
 .../mattermost-desktop/mime-type.patch               | 12 ------------
 3 files changed, 3 insertions(+), 14 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/mattermost-desktop/mime-type.patch

diff --git a/pkgs/applications/networking/instant-messengers/mattermost-desktop/default.nix b/pkgs/applications/networking/instant-messengers/mattermost-desktop/default.nix
index 2e030ddebe46..f5544ab79157 100644
--- a/pkgs/applications/networking/instant-messengers/mattermost-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/mattermost-desktop/default.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation {
 
   src = fetchurl (srcs."${system}" or (throw "Unsupported system ${system}"));
 
-  patches = [ ./mime-type.patch ./exec.patch ];
+  patches = [ ./exec.patch ];
 
   nativeBuildInputs = [ makeWrapper ];
 
diff --git a/pkgs/applications/networking/instant-messengers/mattermost-desktop/exec.patch b/pkgs/applications/networking/instant-messengers/mattermost-desktop/exec.patch
index 87d85e423d5a..004fe05acd3e 100644
--- a/pkgs/applications/networking/instant-messengers/mattermost-desktop/exec.patch
+++ b/pkgs/applications/networking/instant-messengers/mattermost-desktop/exec.patch
@@ -6,7 +6,8 @@ index dd9cf292..636c5ed3 100755
  [Desktop Entry]
  Name=Mattermost
  Comment=Mattermost Desktop application for Linux
--Exec="${FULL_PATH}/mattermost-desktop"
+-Exec="${FULL_PATH}/mattermost-desktop" %U
 +Exec=${FULL_PATH}/mattermost-desktop %U
  Terminal=false
  Type=Application
+ MimeType=x-scheme-handler/mattermost
diff --git a/pkgs/applications/networking/instant-messengers/mattermost-desktop/mime-type.patch b/pkgs/applications/networking/instant-messengers/mattermost-desktop/mime-type.patch
deleted file mode 100644
index 0537971f67de..000000000000
--- a/pkgs/applications/networking/instant-messengers/mattermost-desktop/mime-type.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/src/assets/linux/create_desktop_file.sh b/src/assets/linux/create_desktop_file.sh
-index 63aabe8b..dd9cf292 100755
---- a/create_desktop_file.sh
-+++ b/create_desktop_file.sh
-@@ -12,6 +12,7 @@ Comment=Mattermost Desktop application for Linux
- Exec="${FULL_PATH}/mattermost-desktop" %U
- Terminal=false
- Type=Application
-+MimeType=x-scheme-handler/mattermost-dev
- Icon=${FULL_PATH}/app_icon.png
- Categories=Network;InstantMessaging;
- EOS
