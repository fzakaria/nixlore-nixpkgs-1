From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mailmanPackages.hyperkitty: fix build with python 3.13
Date: Fri, 20 Jun 2025 18:47:07 +0000
Message-ID: <418494.patch.9bf4b27e01c9@nixpkgs.nixlore.dev>
In-Reply-To: <418494@nixpkgs.nixlore.dev>
References: <418494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418494/commits/9bf4b27e01c9527a02547bf42070acd32cdc5ce3
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/mailman/hyperkitty.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/servers/mail/mailman/hyperkitty.nix b/pkgs/servers/mail/mailman/hyperkitty.nix
index be9dbbcf2d1b..3e394eb1a1b9 100644
--- a/pkgs/servers/mail/mailman/hyperkitty.nix
+++ b/pkgs/servers/mail/mailman/hyperkitty.nix
@@ -26,6 +26,12 @@ buildPythonPackage rec {
       url = "https://gitlab.com/mailman/hyperkitty/-/commit/2d69f420c603356a639a6b6243e1059a0089b7eb.patch";
       hash = "sha256-zo+dK8DFMkHlMrOVSUtelhAq+cxJE4gLG00LvuAlWKA=";
     })
+    # Fix test with python 3.13
+    # https://gitlab.com/mailman/hyperkitty/-/merge_requests/657
+    (fetchpatch {
+      url = "https://gitlab.com/mailman/hyperkitty/-/commit/6c3d402dc0981e545081a3baf13db7e491356e75.patch";
+      hash = "sha256-ep9cFZe9/sIfIP80pLBOMYkJKWvNT7DRqg80DQSdRFw=";
+    })
   ];
 
   build-system = [
