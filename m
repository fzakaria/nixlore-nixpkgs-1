From: "Cassandra Choi" <nrocinu.lahwran@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webcord: add libnotify to runtime dependencies
Date: Sun, 07 Jan 2024 07:15:11 +0000
Message-ID: <279306.patch.efb47accfef8@nixpkgs.nixlore.dev>
In-Reply-To: <279306@nixpkgs.nixlore.dev>
References: <279306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279306/commits/efb47accfef830759005330bd8f8be1eda5f16c7
X-GitHub-Login: BobobUnicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes notifications not showing.
---
 .../networking/instant-messengers/webcord/default.nix           | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/webcord/default.nix b/pkgs/applications/networking/instant-messengers/webcord/default.nix
index 6549c533c26f..5e76ac99e277 100644
--- a/pkgs/applications/networking/instant-messengers/webcord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/webcord/default.nix
@@ -5,6 +5,7 @@
 , python3
 , pipewire
 , libpulseaudio
+, libnotify
 , xdg-utils
 , electron_28
 , makeDesktopItem
@@ -44,6 +45,7 @@ buildNpmPackage rec {
       libPath = lib.makeLibraryPath [
         libpulseaudio
         pipewire
+        libnotify
       ];
       binPath = lib.makeBinPath [ xdg-utils ];
     in
