From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usbguard: Pin protobuf_29 to fix build failure
Date: Tue, 06 May 2025 18:23:47 +0000
Message-ID: <404706.patch.1f4f77d3b89e@nixpkgs.nixlore.dev>
In-Reply-To: <404706@nixpkgs.nixlore.dev>
References: <404706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404706/commits/1f4f77d3b89eed2adb5d4fd55f4fd5c4f76d1ca5
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 pkgs/by-name/us/usbguard/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/us/usbguard/package.nix b/pkgs/by-name/us/usbguard/package.nix
index 9c2c6a2a495b..bdcd016cf0e3 100644
--- a/pkgs/by-name/us/usbguard/package.nix
+++ b/pkgs/by-name/us/usbguard/package.nix
@@ -16,11 +16,14 @@
   libqb,
   libseccomp,
   polkit,
-  protobuf,
+  protobuf_29,
   audit,
   libsodium,
 }:
 
+let
+  protobuf = protobuf_29;
+in
 stdenv.mkDerivation rec {
   version = "1.1.3";
   pname = "usbguard";
