From: "Hugo Herter" <git@hugoherter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x-air-edit: init at 1.8.1
Date: Thu, 12 Dec 2024 09:01:48 +0000
Message-ID: <364519.patch.1782abf457ff@nixpkgs.nixlore.dev>
In-Reply-To: <364519@nixpkgs.nixlore.dev>
References: <364519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364519/commits/1782abf457fffac624659dcc68a04885b78cea64
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds Behringer X-Air-Edit, simular to the already present X32Edit
but for the X-Air series of mixers.
---
 pkgs/applications/audio/midas/x-air-edit.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)
 create mode 100644 pkgs/applications/audio/midas/x-air-edit.nix

diff --git a/pkgs/applications/audio/midas/x-air-edit.nix b/pkgs/applications/audio/midas/x-air-edit.nix
new file mode 100644
index 000000000000..6fa4b6668d88
--- /dev/null
+++ b/pkgs/applications/audio/midas/x-air-edit.nix
@@ -0,0 +1,11 @@
+{ callPackage, ... } @ args:
+
+callPackage ./generic.nix (args // rec {
+  brand = "Behringer";
+  type = "X-AIR";
+  version = "1.8.1";
+  # url = "https://mediadl.musictribe.com/download/software/behringer/${type}/${type}-Edit_LINUX_${version}.tar.gz";
+  url = "https://mediadl.musictribe.com/download/software/behringer/XAIR/${version}/${type}-Edit_LINUX_${version}.tar.gz";
+  sha256 = "vFy3/iAsGs1IlBSYAX5zTghbPtBfFCUtqVFxfMsFCGY=";
+  homepage = "https://www.behringer.com/behringer/product?modelCode=0605-AAC";
+})
