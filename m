From: "huantian" <davidtianli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tauon: turn discord rpc on by default
Date: Thu, 15 Aug 2024 20:14:09 +0000
Message-ID: <334950.patch.4c4ca343415a@nixpkgs.nixlore.dev>
In-Reply-To: <334950@nixpkgs.nixlore.dev>
References: <334950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334950/commits/4c4ca343415a60bd18d50a0bdbdc4b8780ae67d4
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream includes this on by default, and it's more convenient for users
if they don't have to turn this on both in application settings, and
in the derivation arguments.

discord rpc doesn't take up a lot of space or time to build either,
as it's just an additional pythong module.
---
 pkgs/applications/audio/tauon/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/tauon/default.nix b/pkgs/applications/audio/tauon/default.nix
index bc7bf1d195d8..b7e954abc4df 100644
--- a/pkgs/applications/audio/tauon/default.nix
+++ b/pkgs/applications/audio/tauon/default.nix
@@ -23,7 +23,7 @@
   wavpack,
   ffmpeg,
   pulseaudio,
-  withDiscordRPC ? false,
+  withDiscordRPC ? true,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
