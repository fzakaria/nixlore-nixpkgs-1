From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfce.xfce4-settings: Fix screen locked but lockscreen invisible after suspend
Date: Sun, 24 Nov 2024 15:52:19 +0000
Message-ID: <358747.patch.f19e0f76f469@nixpkgs.nixlore.dev>
In-Reply-To: <358747@nixpkgs.nixlore.dev>
References: <358747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358747/commits/f19e0f76f469784ce8800898327799abd183c3cc
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1077277.
---
 pkgs/desktops/xfce/core/xfce4-settings/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/xfce/core/xfce4-settings/default.nix b/pkgs/desktops/xfce/core/xfce4-settings/default.nix
index 05923da38aeb..73f22d35f0fd 100644
--- a/pkgs/desktops/xfce/core/xfce4-settings/default.nix
+++ b/pkgs/desktops/xfce/core/xfce4-settings/default.nix
@@ -9,7 +9,9 @@
 , libxfce4util
 , libxklavier
 , upower
-, withUpower ? true
+# Disabled by default on upstream and actually causes issues:
+# https://gitlab.xfce.org/xfce/xfce4-settings/-/issues/222
+, withUpower ? false
 , xfconf
 , xf86inputlibinput
 , colord
