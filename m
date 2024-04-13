From: "Toast" <39011842+toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] handheld-daemon: patch generated udev rules to use chmod from nix store
Date: Sat, 13 Apr 2024 14:17:25 +0000
Message-ID: <303846.patch.3b96a3c082f6@nixpkgs.nixlore.dev>
In-Reply-To: <303846@nixpkgs.nixlore.dev>
References: <303846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303846/commits/3b96a3c082f6b0e9f7e2eabcc18cf599a0c7eb63
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/handheld-daemon/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
index f0ce6e9648e3..72981284e2e9 100644
--- a/pkgs/by-name/ha/handheld-daemon/package.nix
+++ b/pkgs/by-name/ha/handheld-daemon/package.nix
@@ -5,6 +5,7 @@
 , lib
 , python3
 , toybox
+, coreutils
 }:
 python3.pkgs.buildPythonApplication rec {
   pname = "handheld-daemon";
@@ -38,6 +39,10 @@ python3.pkgs.buildPythonApplication rec {
     hidapi=${ hidapi }/lib/
     test -d $hidapi || { echo "ERROR: $hidapi doesn't exist, please update/fix this build expression."; exit 1; }
     sed -i -e "s|libhidapi|$hidapi/libhidapi|" src/hhd/controller/lib/hid.py
+
+    # The generated udev rules point to /bin/chroot, which does not exist in NixOS
+    chmod=${ coreutils }/bin/chmod
+    sed -i -e "s|/bin/chmod|$chmod|" src/hhd/controller/lib/hide.py
   '';
 
   postInstall = ''
