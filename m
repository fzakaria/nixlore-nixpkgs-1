From: "Toast" <39011842+toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] handheld-daemon: fix typo in comment
Date: Sat, 13 Apr 2024 14:17:30 +0000
Message-ID: <303846.patch.f7b450a4d83a@nixpkgs.nixlore.dev>
In-Reply-To: <303846@nixpkgs.nixlore.dev>
References: <303846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303846/commits/f7b450a4d83aec36be9c1576cb69b92c7895b33d
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/handheld-daemon/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
index 4189bf0483b9..5087698c7934 100644
--- a/pkgs/by-name/ha/handheld-daemon/package.nix
+++ b/pkgs/by-name/ha/handheld-daemon/package.nix
@@ -39,7 +39,7 @@ python3.pkgs.buildPythonApplication rec {
     test -d $hidapi || { echo "ERROR: $hidapi doesn't exist, please update/fix this build expression."; exit 1; }
     sed -i -e "s|libhidapi|$hidapi/libhidapi|" src/hhd/controller/lib/hid.py
 
-    # The generated udev rules point to /bin/chroot, which does not exist in NixOS
+    # The generated udev rules point to /bin/chmod, which does not exist in NixOS
     chmod=${ toybox }/bin/chmod
     sed -i -e "s|/bin/chmod|$chmod|" src/hhd/controller/lib/hide.py
   '';
