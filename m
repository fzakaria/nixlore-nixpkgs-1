From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] quodlibet: remove option that no longer exists
Date: Sat, 13 Jul 2024 21:13:35 +0000
Message-ID: <326924.patch.38a8afb747cc@nixpkgs.nixlore.dev>
In-Reply-To: <326924@nixpkgs.nixlore.dev>
References: <326924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326924/commits/38a8afb747cc952abc440d62bce5ac2451ef1204
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream removed this at https://github.com/quodlibet/quodlibet/commit/53c05c1160fd22bcceee4412a0741a9fade339ed
---
 pkgs/applications/audio/quodlibet/default.nix | 2 --
 pkgs/top-level/all-packages.nix               | 1 -
 2 files changed, 3 deletions(-)

diff --git a/pkgs/applications/audio/quodlibet/default.nix b/pkgs/applications/audio/quodlibet/default.nix
index 66d74efdcfd7..e9b36ce4f990 100644
--- a/pkgs/applications/audio/quodlibet/default.nix
+++ b/pkgs/applications/audio/quodlibet/default.nix
@@ -26,7 +26,6 @@
 , withDbusPython ? false
 , withMusicBrainzNgs ? false
 , withPahoMqtt ? false
-, withPyInotify ? false
 , withPypresence ? false
 , withSoco ? false
 
@@ -104,7 +103,6 @@ python3.pkgs.buildPythonApplication rec {
   ++ lib.optionals withDbusPython [ dbus-python ]
   ++ lib.optionals withMusicBrainzNgs [ musicbrainzngs ]
   ++ lib.optionals withPahoMqtt [ paho-mqtt ]
-  ++ lib.optionals withPyInotify [ pyinotify ]
   ++ lib.optionals withPypresence [ pypresence ]
   ++ lib.optionals withSoco [ soco ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3bd6f11e7a8a..b872eef6d499 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33617,7 +33617,6 @@ with pkgs;
     withDbusPython = true;
     withMusicBrainzNgs = true;
     withPahoMqtt = true;
-    withPyInotify = true;
     withPypresence = true;
     withSoco = true;
   };
