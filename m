From: "Adam Mitha" <amitha@qumulo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vmTool: add Ubuntu 24.04 Noble (amd64)
Date: Tue, 04 Mar 2025 01:04:43 +0000
Message-ID: <386888.patch.952f5af9f06b@nixpkgs.nixlore.dev>
In-Reply-To: <386888@nixpkgs.nixlore.dev>
References: <386888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386888/commits/952f5af9f06bf3fc0b92bebeeb26d634e79ac68d
X-GitHub-Login: adammitha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/vm/default.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index 65687b72461f..8c411441147a 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -1025,6 +1025,23 @@ rec {
       packages = commonDebPackages ++ [ "diffutils" "libc-bin" ];
     };
 
+    ubuntu2404x86_64 = {
+      name = "ubuntu-24.04-noble-amd64";
+      fullName = "Ubuntu 24.04 Noble (amd64)";
+      packagesLists =
+        [ (fetchurl {
+            url = "mirror://ubuntu/dists/noble/main/binary-amd64/Packages.xz";
+            sha256 = "sha256-KmoZnhAxpcJ5yzRmRtWUmT81scA91KgqqgMjmA3ZJFE=";
+          })
+          (fetchurl {
+            url = "mirror://ubuntu/dists/noble/universe/binary-amd64/Packages.xz";
+            sha256 = "sha256-upBX+huRQ4zIodJoCNAMhTif4QHQwUliVN+XI2QFWZo=";
+          })
+        ];
+      urlPrefix = "mirror://ubuntu";
+      packages = commonDebPackages ++ [ "diffutils" "libc-bin" ];
+    };
+
     debian10i386 = {
       name = "debian-10.13-buster-i386";
       fullName = "Debian 10.13 Buster (i386)";
