From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/cinnamon: Scale slick-greeter for OCR tests
Date: Sat, 08 Feb 2025 01:15:21 +0000
Message-ID: <380251.patch.d339cc6d0dc7@nixpkgs.nixlore.dev>
In-Reply-To: <380251@nixpkgs.nixlore.dev>
References: <380251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380251/commits/d339cc6d0dc7fcef02e335d5ce4bc9da2a791ead
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise it sometimes fails to find Alice Foobar for me.
---
 nixos/tests/cinnamon.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/tests/cinnamon.nix b/nixos/tests/cinnamon.nix
index e52146568ae5..34777f8ee7b2 100644
--- a/nixos/tests/cinnamon.nix
+++ b/nixos/tests/cinnamon.nix
@@ -18,6 +18,11 @@ import ./make-test-python.nix (
 
         # For the sessionPath subtest.
         services.xserver.desktopManager.cinnamon.sessionPath = [ pkgs.gpaste ];
+
+        # For OCR test.
+        services.xserver.displayManager.lightdm.greeters.slick.extraConfig = ''
+          enable-hidpi = on
+        '';
       };
 
     enableOCR = true;
