From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] matterbridge: move to by-name
Date: Thu, 29 Aug 2024 17:21:26 +0000
Message-ID: <338232.patch.6b82acb57778@nixpkgs.nixlore.dev>
In-Reply-To: <338232@nixpkgs.nixlore.dev>
References: <338232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338232/commits/6b82acb5777839889fa63adcd23c788e14aa996b
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/by-name/ma/matterbridge/package.nix | 29 ++++++++++++++++++++++++
 pkgs/servers/matterbridge/default.nix    | 29 ------------------------
 pkgs/top-level/all-packages.nix          |  1 -
 3 files changed, 29 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/by-name/ma/matterbridge/package.nix
 delete mode 100644 pkgs/servers/matterbridge/default.nix

diff --git a/pkgs/by-name/ma/matterbridge/package.nix b/pkgs/by-name/ma/matterbridge/package.nix
new file mode 100644
index 000000000000..d847c02f3aa2
--- /dev/null
+++ b/pkgs/by-name/ma/matterbridge/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule {
+  pname = "matterbridge";
+  version = "1.26.0-unstable-2024-08-27";
+
+  src = fetchFromGitHub {
+    owner = "42wim";
+    repo = "matterbridge";
+    rev = "c4157a4d5b49fce79c80a30730dc7c404bacd663";
+    hash = "sha256-ZnNVDlrkZd/I0NWmQMZzJ3RIruH0ARoVKJ4EyYVdMiw=";
+  };
+
+  subPackages = [ "." ];
+
+  vendorHash = null;
+
+  meta = {
+    description = "Simple bridge between Mattermost, IRC, XMPP, Gitter, Slack, Discord, Telegram, Rocket.Chat, Hipchat(via xmpp), Matrix and Steam";
+    homepage = "https://github.com/42wim/matterbridge";
+    license = with lib.licenses; [ asl20 ];
+    maintainers = with lib.maintainers; [ ryantm ];
+    mainProgram = "matterbridge";
+  };
+}
diff --git a/pkgs/servers/matterbridge/default.nix b/pkgs/servers/matterbridge/default.nix
deleted file mode 100644
index d847c02f3aa2..000000000000
--- a/pkgs/servers/matterbridge/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule {
-  pname = "matterbridge";
-  version = "1.26.0-unstable-2024-08-27";
-
-  src = fetchFromGitHub {
-    owner = "42wim";
-    repo = "matterbridge";
-    rev = "c4157a4d5b49fce79c80a30730dc7c404bacd663";
-    hash = "sha256-ZnNVDlrkZd/I0NWmQMZzJ3RIruH0ARoVKJ4EyYVdMiw=";
-  };
-
-  subPackages = [ "." ];
-
-  vendorHash = null;
-
-  meta = {
-    description = "Simple bridge between Mattermost, IRC, XMPP, Gitter, Slack, Discord, Telegram, Rocket.Chat, Hipchat(via xmpp), Matrix and Steam";
-    homepage = "https://github.com/42wim/matterbridge";
-    license = with lib.licenses; [ asl20 ];
-    maintainers = with lib.maintainers; [ ryantm ];
-    mainProgram = "matterbridge";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4be7ec3ca2cd..a9d2c5cd6d5c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25137,7 +25137,6 @@ with pkgs;
 
   mattermost = callPackage ../servers/mattermost { };
   matterircd = callPackage ../servers/mattermost/matterircd.nix { };
-  matterbridge = callPackage ../servers/matterbridge { };
 
   mattermost-desktop = callPackage ../applications/networking/instant-messengers/mattermost-desktop { };
 
