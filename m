From: "Lan Tian" <xuyh0120@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] svp: expose mpv-unwrapped and wrapMpv options for easier override
Date: Wed, 13 Mar 2024 02:27:57 +0000
Message-ID: <295503.patch.560e01e6d8e8@nixpkgs.nixlore.dev>
In-Reply-To: <295503@nixpkgs.nixlore.dev>
References: <295503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295503/commits/560e01e6d8e811c2bf3315e80c59f2994481b36f
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svp/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sv/svp/package.nix b/pkgs/by-name/sv/svp/package.nix
index 639c67d8cd11..b5be593f544c 100644
--- a/pkgs/by-name/sv/svp/package.nix
+++ b/pkgs/by-name/sv/svp/package.nix
@@ -20,9 +20,12 @@
 , vapoursynth
 , xdg-utils
 , xorg
+  # MPV dependencies for easier override
+, mpv-unwrapped
+, wrapMpv
 }:
 let
-  mpvForSVP = callPackage ./mpv.nix { };
+  mpvForSVP = callPackage ./mpv.nix { inherit mpv-unwrapped wrapMpv; };
 
   # Script provided by GitHub user @xrun1
   # https://github.com/xddxdd/nur-packages/issues/31#issuecomment-1812591688
