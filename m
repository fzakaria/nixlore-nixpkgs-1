From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] element-web: add back conf override option
Date: Sat, 21 Dec 2024 04:51:06 +0000
Message-ID: <367004.patch.f49a12ef33ba@nixpkgs.nixlore.dev>
In-Reply-To: <367004@nixpkgs.nixlore.dev>
References: <367004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367004/commits/f49a12ef33ba9095f7902d55f148794845d30b77
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 64b85b80e49d965f4fdd8a90cd4a88c4ff4a8438)
---
 pkgs/top-level/all-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 25131feee019..072e45b9924e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2326,6 +2326,10 @@ with pkgs;
 
   electronplayer = callPackage ../applications/video/electronplayer/electronplayer.nix { };
 
+  element-web = callPackage ../by-name/el/element-web/package.nix {
+    conf = config.element-web.conf or { };
+  };
+
   elm-github-install = callPackage ../tools/package-management/elm-github-install { };
 
   espanso-wayland = espanso.override {
