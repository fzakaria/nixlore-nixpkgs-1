From: "Friedrich Altheide" <11352905+FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] virtualbox: remove old patch
Date: Sat, 01 Jun 2024 12:02:54 +0000
Message-ID: <316400.patch.d44004535b1d@nixpkgs.nixlore.dev>
In-Reply-To: <316400@nixpkgs.nixlore.dev>
References: <316400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316400/commits/d44004535b1df3583503f2bfe2deac7888ab3dc7
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f9966d5fb7bfb2112eb638d3aab7572c9e6b78d9)
---
 pkgs/applications/virtualization/virtualbox/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index de3f60989713..e86534cb5cd9 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -142,10 +142,6 @@ in stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     sed -i -e 's|/sbin/ifconfig|${nettools}/bin/ifconfig|' \
       src/VBox/HostDrivers/adpctl/VBoxNetAdpCtl.cpp
-  '' + optionalString headless ''
-    # Fix compile error in version 6.1.6
-    substituteInPlace src/VBox/HostServices/SharedClipboard/VBoxSharedClipboardSvc-x11-stubs.cpp \
-      --replace PSHCLFORMATDATA PSHCLFORMATS
   '';
 
   # first line: ugly hack, and it isn't yet clear why it's a problem
