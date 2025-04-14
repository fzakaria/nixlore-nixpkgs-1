From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] chromium: make warnObsoleteVersionConditional conditional
Date: Mon, 14 Apr 2025 21:02:31 +0000
Message-ID: <398678.patch.dc5d95a83d6f@nixpkgs.nixlore.dev>
In-Reply-To: <398678@nixpkgs.nixlore.dev>
References: <398678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398678/commits/dc5d95a83d6fe7dd6ef14732634f8e110042d265
X-GitHub-Login: devvythelopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prior to this, an obsolete version conditional would trigger an eval
warning telling you that it can be safely removed now.

In an attempt to make electron-source EOL removals a bit easier for the
electron maintainers, mute those warnings by default. This way, electron
maintainers can remove their EOL version on their own and aren't
required to also touch the chromium derivation for cleanup.

Chromium maintainers (or anyone, really) are able to opt-into those
warnings by changing the value of enabled to true locally and act
accordingly.

Hope this clears a hurdle for the electron maintainers.

(cherry picked from commit 8f16c0955ec3918f2b68ec9081633952e9155a5c)
---
 pkgs/applications/networking/browsers/chromium/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index 9802a36ed0ee..f4a882494fc6 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -50,8 +50,10 @@ let
     min-version: result:
     let
       min-supported-version = (lib.head (lib.attrValues electron-source)).unwrapped.info.chromium.version;
+      # Warning can be toggled by changing the value of enabled:
+      enabled = false;
     in
-    lib.warnIf (lib.versionAtLeast min-supported-version min-version)
+    lib.warnIf (enabled && lib.versionAtLeast min-supported-version min-version)
       "chromium: min-supported-version ${min-supported-version} is newer than a conditional bounded at ${min-version}. You can safely delete it."
       result;
   chromiumVersionAtLeast =
