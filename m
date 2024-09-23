From: "Jason Yundt" <jason@jasonyundt.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] msmtp: add updateScript
Date: Mon, 23 Sep 2024 00:16:38 +0000
Message-ID: <343831.patch.1383f108d244@nixpkgs.nixlore.dev>
In-Reply-To: <343831@nixpkgs.nixlore.dev>
References: <343831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343831/commits/1383f108d244d22265a66994aeb2ee3c89491571
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that msmtp has an update script, the r-ryantm bot should start
automatically submitting pull requests that will update msmtp [1]. Those
pull requests will help us keep msmtp more up to date (we still haven’t
updated to msmtp 1.8.26, and that was released four months ago).

[1]: <https://nix-community.github.io/nixpkgs-update/nixpkgs-maintainer-faq/#no-update>
[2]: <https://marlam.de/msmtp/news/msmtp-1-8-26>
---
 pkgs/applications/networking/msmtp/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/msmtp/default.nix b/pkgs/applications/networking/msmtp/default.nix
index 6bd0f38ba6f4..41de81d54ca4 100644
--- a/pkgs/applications/networking/msmtp/default.nix
+++ b/pkgs/applications/networking/msmtp/default.nix
@@ -20,6 +20,7 @@
 , withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd
 , systemd
 , withScripts ? true
+, gitUpdater
 }:
 
 let
@@ -135,5 +136,8 @@ if withScripts then
     name = "msmtp-${version}";
     inherit version meta;
     paths = [ binaries scripts ];
-    passthru = { inherit binaries scripts; };
+    passthru = {
+      inherit binaries scripts src;
+      updateScript = gitUpdater { rev-prefix = "msmtp-"; };
+    };
   } else binaries
