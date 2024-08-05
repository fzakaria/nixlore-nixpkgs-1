From: "harrys522" <hsackman@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] Minor changes for ssh key related parameter. Might not be correct approach to handling access.
Date: Mon, 05 Aug 2024 04:06:22 +0000
Message-ID: <332392.patch.06c5fa7a4a11@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/06c5fa7a4a115c34a7f9b783106fc3f71bdf10ee
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 packages/iso.nix | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/packages/iso.nix b/packages/iso.nix
index 7e3b56cd9943..c272a4a07668 100644
--- a/packages/iso.nix
+++ b/packages/iso.nix
@@ -14,6 +14,11 @@ let
         getty = {
           greetingLine = ''<<< Welcome to Openmesh Xnode/OS ${config.system.nixos.label} (\m) - \l >>>'';
         };
+        openssh = {
+          enable = true;
+          settings.PasswordAuthentication = false;
+          settings.KbdInteractiveAuthentication = false;
+        };
       };
       boot = {
         loader = {
@@ -30,9 +35,9 @@ let
         makeUsbBootable = true;
       };
       environment = {
-        systemPackages = [
-          pkgs.nyancat
-        ];
+        systemPackages = with pkgs; [
+          prometheus grafana 
+        ]
       };
       networking = {
         hostName = "xnode";
@@ -46,13 +51,6 @@ let
           };
         };
       };
-      services = {
-        openssh = {
-          enable = true;
-          settings.PasswordAuthentication = false;
-          settings.KbdInteractiveAuthentication = false;
-        };
-      };
     };
   };
 in
