From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uwsm: add missing systemd dependency
Date: Tue, 26 Nov 2024 08:06:13 +0000
Message-ID: <359213.patch.25336ade492a@nixpkgs.nixlore.dev>
In-Reply-To: <359213@nixpkgs.nixlore.dev>
References: <359213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359213/commits/25336ade492a455108a0948cb12edf82512dcb42
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NOT a requirement to build, but a runtime dependency. Ideally, it is present in all environments, but let's not take any chances.

(cherry picked from commit a20bd2cca935ff6bd5dee07722e78d8a3174bf56)
---
 pkgs/by-name/uw/uwsm/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/uw/uwsm/package.nix b/pkgs/by-name/uw/uwsm/package.nix
index 6ad4f1f18868..fa671e540eca 100644
--- a/pkgs/by-name/uw/uwsm/package.nix
+++ b/pkgs/by-name/uw/uwsm/package.nix
@@ -13,6 +13,7 @@
   libnotify,
   newt,
   python3Packages,
+  systemd,
   util-linux,
   fumonSupport ? true,
   uuctlSupport ? true,
@@ -49,6 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     newt # whiptail
     libnotify # notify
     bash # sh
+    systemd
     python
   ] ++ (lib.optionals uuctlSupport [ dmenu ]);
 
