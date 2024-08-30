From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [staging-next] nixos/fontconfig: hack to put everyone's fonts back
Date: Fri, 30 Aug 2024 05:54:57 +0000
Message-ID: <338326.patch.49d33d4a6b15@nixpkgs.nixlore.dev>
In-Reply-To: <338326@nixpkgs.nixlore.dev>
References: <338326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338326/commits/49d33d4a6b15330b492a194edc4b67fb20a15fa1
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/fonts/fontconfig.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/fonts/fontconfig.nix b/nixos/modules/config/fonts/fontconfig.nix
index 9a9ac08eefeb..a44b1fecd29a 100644
--- a/nixos/modules/config/fonts/fontconfig.nix
+++ b/nixos/modules/config/fonts/fontconfig.nix
@@ -180,8 +180,14 @@ let
     mkdir -p $dst
 
     # fonts.conf
-    ln -s ${pkg.out}/etc/fonts/fonts.conf \
+    cp ${pkg.out}/etc/fonts/fonts.conf \
           $dst/../fonts.conf
+
+    # horrible sed hack to add the line that was accidentally removed
+    # from the default config in #324516
+    # FIXME: fix that, revert this
+    sed "5i <include ignore_missing="yes">/etc/fonts/conf.d</include>" -i $dst/../fonts.conf
+
     # TODO: remove this legacy symlink once people stop using packages built before #95358 was merged
     mkdir -p $out/etc/fonts/2.11
     ln -s /etc/fonts/fonts.conf \
