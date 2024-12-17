From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] element-web: add back conf override option
Date: Tue, 17 Dec 2024 17:38:30 +0000
Message-ID: <365951.patch.64b85b80e49d@nixpkgs.nixlore.dev>
In-Reply-To: <365951@nixpkgs.nixlore.dev>
References: <365951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365951/commits/64b85b80e49d965f4fdd8a90cd4a88c4ff4a8438
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f9cbdba067b0..cfc43e7f0993 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2290,6 +2290,10 @@ with pkgs;
 
   electronplayer = callPackage ../applications/video/electronplayer/electronplayer.nix { };
 
+  element-web = callPackage ../by-name/el/element-web/package.nix {
+    conf = config.element-web.conf or { };
+  };
+
   elm-github-install = callPackage ../tools/package-management/elm-github-install { };
 
   espanso-wayland = espanso.override {
