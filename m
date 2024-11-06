From: "amesgen" <amesgen@amesgen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/keepassxc: work around OCR issues
Date: Wed, 06 Nov 2024 01:08:30 +0000
Message-ID: <353938.patch.852523aa47a7@nixpkgs.nixlore.dev>
In-Reply-To: <353938@nixpkgs.nixlore.dev>
References: <353938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353938/commits/852523aa47a72a1c88f28d7779bdc898ddf9150f
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since https://github.com/NixOS/nixpkgs/pull/288208, the OCR got worse and can't
seem to be able to read the text from title bars 😭. Setting the background
color to white fixes the problem.

https://ice-wm.org/manual/icewm-11.html
https://ice-wm.org/man/icewm-prefoverride
---
 nixos/tests/keepassxc.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/tests/keepassxc.nix b/nixos/tests/keepassxc.nix
index a4f452412cdf..70075ddab865 100644
--- a/nixos/tests/keepassxc.nix
+++ b/nixos/tests/keepassxc.nix
@@ -17,6 +17,11 @@ import ./make-test-python.nix ({ pkgs, ...} :
 
     services.xserver.enable = true;
 
+    # for better OCR
+    environment.etc."icewm/prefoverride".text = ''
+      ColorActiveTitleBar = "rgb:FF/FF/FF"
+    '';
+
     # Regression test for https://github.com/NixOS/nixpkgs/issues/163482
     qt = {
       enable = true;
