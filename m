From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] electron: fix a bug in update.py
Date: Fri, 13 Sep 2024 08:56:24 +0000
Message-ID: <341531.patch.96c71b8582bb@nixpkgs.nixlore.dev>
In-Reply-To: <341531@nixpkgs.nixlore.dev>
References: <341531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341531/commits/96c71b8582bbf8cf6a0443165a2307892f43680b
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The supported version range no longer gets cached as it gets out of
date pretty quickly.
---
 pkgs/development/tools/electron/update.py | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/electron/update.py b/pkgs/development/tools/electron/update.py
index 022306a2bacf..14ccfe6d84a3 100755
--- a/pkgs/development/tools/electron/update.py
+++ b/pkgs/development/tools/electron/update.py
@@ -321,7 +321,6 @@ class ElectronChromedriverRepo(ElectronBinRepo):
 # and it is rather pointless trying to update those.
 #
 # https://endoflife.date/electron
-@memory.cache
 def supported_version_range() -> range:
     """Returns a range of electron releases that have not reached end-of-life yet"""
     releases_json = json.loads(
