From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] zoom-us: provide pipewire program to fix error message
Date: Tue, 11 Feb 2025 21:12:54 +0000
Message-ID: <381281.patch.7b30dbddcc6e@nixpkgs.nixlore.dev>
In-Reply-To: <381281@nixpkgs.nixlore.dev>
References: <381281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381281/commits/7b30dbddcc6ebe592a8895d365c305b2d0b0daa3
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without `pipewire` being in PATH, zoom complains

> sh: pipewire: not found
---
 pkgs/by-name/zo/zoom-us/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
index 96419e7ad8b9..24308f72809e 100644
--- a/pkgs/by-name/zo/zoom-us/package.nix
+++ b/pkgs/by-name/zo/zoom-us/package.nix
@@ -123,6 +123,7 @@ let
       coreutils
       glib.dev
       pciutils
+      pipewire
       procps
       util-linux
     ]
