From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfce.tumbler: enable webp thumbnailer support
Date: Sat, 07 Sep 2024 19:48:58 +0000
Message-ID: <340364.patch.cf616388d25a@nixpkgs.nixlore.dev>
In-Reply-To: <340364@nixpkgs.nixlore.dev>
References: <340364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340364/commits/cf616388d25a644efe31b199e8e64463dde142a9
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/xfce/core/tumbler/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/desktops/xfce/core/tumbler/default.nix b/pkgs/desktops/xfce/core/tumbler/default.nix
index f43a465ed98b..302a635f0904 100644
--- a/pkgs/desktops/xfce/core/tumbler/default.nix
+++ b/pkgs/desktops/xfce/core/tumbler/default.nix
@@ -8,6 +8,7 @@
 , libgsf
 , poppler
 , gst_all_1
+, webp-pixbuf-loader
 , libxfce4util
 }:
 
@@ -32,6 +33,12 @@ mkXfceDerivation {
     poppler # technically the glib binding
   ];
 
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix XDG_DATA_DIRS : "${webp-pixbuf-loader}/share"
+    )
+  '';
+
   # WrapGAppsHook won't touch this binary automatically, so we wrap manually.
   postFixup = ''
     wrapProgram $out/lib/tumbler-1/tumblerd "''${gappsWrapperArgs[@]}"
