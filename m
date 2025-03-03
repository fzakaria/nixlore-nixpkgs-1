From: "Spencer Baugh" <sbaugh@catern.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xpra: add libsystemd for optional systemd support
Date: Mon, 03 Mar 2025 18:48:55 +0000
Message-ID: <386801.patch.e30a62093e92@nixpkgs.nixlore.dev>
In-Reply-To: <386801@nixpkgs.nixlore.dev>
References: <386801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386801/commits/e30a62093e92954f35732777c5588bd9f3d09afd
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When libsystemd is available, xpra supports socket activation.  This
might as well be available by default, so enable it.
---
 pkgs/tools/X11/xpra/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/X11/xpra/default.nix b/pkgs/tools/X11/xpra/default.nix
index bd43082ba12b..7af4d2e4e46d 100644
--- a/pkgs/tools/X11/xpra/default.nix
+++ b/pkgs/tools/X11/xpra/default.nix
@@ -22,6 +22,7 @@
   librsvg,
   libvpx,
   libwebp,
+  systemd,
   lz4,
   nv-codec-headers-10,
   nvidia_x11 ? null,
@@ -155,6 +156,7 @@ buildPythonApplication rec {
       x264
       x265
       xxHash
+      systemd
     ]
     ++ lib.optional withNvenc [
       nvencHeaders
