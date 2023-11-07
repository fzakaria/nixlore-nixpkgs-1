From: "Babbaj" <babbaj45@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openrazer-daemon: fix notifications
Date: Tue, 07 Nov 2023 07:26:51 +0000
Message-ID: <266009.patch.dae16c0339ff@nixpkgs.nixlore.dev>
In-Reply-To: <266009@nixpkgs.nixlore.dev>
References: <266009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266009/commits/dae16c0339ff6187fdabbf8ddf9382b980c839d8
X-GitHub-Login: babbaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/openrazer/daemon.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/openrazer/daemon.nix b/pkgs/development/python-modules/openrazer/daemon.nix
index 622917e8a3e7..ea90e089ec34 100644
--- a/pkgs/development/python-modules/openrazer/daemon.nix
+++ b/pkgs/development/python-modules/openrazer/daemon.nix
@@ -11,6 +11,7 @@
 , pyudev
 , setproctitle
 , wrapGAppsHook
+, notify2
 }:
 
 let
@@ -39,6 +40,7 @@ buildPythonPackage (common // {
     pygobject3
     pyudev
     setproctitle
+    notify2
   ];
 
   postInstall = ''
