From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/41] iso-image: restore root= command line parameter
Date: Mon, 11 Dec 2023 15:09:50 +0000
Message-ID: <273567.patch.28eaa35589e6@nixpkgs.nixlore.dev>
In-Reply-To: <273567@nixpkgs.nixlore.dev>
References: <273567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273567/commits/28eaa35589e6f450ab29827d29a94ad8871ba44a
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/cd-dvd/iso-image.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index 3ca6bf0adcbb..0e11847ccc08 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -820,9 +820,8 @@ in
     # `root=/dev/disk/by-label/...' here, but UNetbootin doesn't
     # recognise that.
 
-    # TODO: restore this label, at least when not secure-booting
-    boot.kernelParams =
-      [ #"root=LABEL=${config.isoImage.volumeID}"
+    boot.kernelParams = lib.mkIf (!config.boot.initrd.systemd.enable)
+      [ "root=LABEL=${config.isoImage.volumeID}"
         "boot.shell_on_fail"
       ];
 
