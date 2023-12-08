From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/40] darwin."10.13.6".darwin-stubs: Adopt
Date: Fri, 08 Dec 2023 22:33:47 +0000
Message-ID: <273017.patch.a989ba4f2ab9@nixpkgs.nixlore.dev>
In-Reply-To: <273017@nixpkgs.nixlore.dev>
References: <273017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273017/commits/a989ba4f2ab93969e62b9b2af414f5bd96e22182
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/darwin-stubs/10.13.6.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/darwin-stubs/10.13.6.nix b/pkgs/os-specific/darwin/darwin-stubs/10.13.6.nix
index 8d288c067bd9..298b9fd6240d 100644
--- a/pkgs/os-specific/darwin/darwin-stubs/10.13.6.nix
+++ b/pkgs/os-specific/darwin/darwin-stubs/10.13.6.nix
@@ -1,4 +1,4 @@
-{ stdenvNoCC, fetchurl }:
+{ lib, stdenvNoCC, fetchurl }:
 
 stdenvNoCC.mkDerivation rec {
   pname = "darwin-stubs";
@@ -15,4 +15,8 @@ stdenvNoCC.mkDerivation rec {
     mkdir $out
     mv stubs/${version}/* $out
   '';
+
+  meta = {
+    maintainers = with lib.maintainers; [ toonn ];
+  };
 }
