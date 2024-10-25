From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nsncd: 1.4.1-unstable-2024-10-03 -> 1.5.1
Date: Fri, 25 Oct 2024 23:31:31 +0000
Message-ID: <351304.patch.de8faed3626b@nixpkgs.nixlore.dev>
In-Reply-To: <351304@nixpkgs.nixlore.dev>
References: <351304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351304/commits/de8faed3626b6c7abed50b84d4d6577268455255
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nsncd/default.nix | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/nsncd/default.nix b/pkgs/os-specific/linux/nsncd/default.nix
index f235fa0646cb..43f19cf6f729 100644
--- a/pkgs/os-specific/linux/nsncd/default.nix
+++ b/pkgs/os-specific/linux/nsncd/default.nix
@@ -7,24 +7,35 @@
   nixosTests,
 }:
 
+let
+  version = "1.5.1";
+in
+
 rustPlatform.buildRustPackage {
   pname = "nsncd";
-  version = "1.4.1-unstable-2024-10-03";
+  inherit version;
 
   src = fetchFromGitHub {
     owner = "twosigma";
     repo = "nsncd";
-    rev = "cf94e3cfc7dfff69867209c7e68945bac2d3913d";
-    hash = "sha256-mjTbyO0b9i4LMv7DWHm0Y4z1pvcapCtFsHLV5cTAxQE=";
+    rev = "v${version}";
+    hash = "sha256-0cFCX5pKvYv6yr4+X5kXGz8clNi/LYndFtHaxSmHN+I=";
   };
 
-  cargoHash = "sha256-cgdob/HmE6I59W5UQRItAFXDj7IvazNt99LbJlKQDNo=";
+  cargoHash = "sha256-1n+yCjuJ7kQkd68AOCVz5MWWe1qItaceT1rDlLi1Vqo=";
 
   checkFlags = [
     # Relies on the test environment to be able to resolve "localhost"
     # on IPv4. That's not the case in the Nix sandbox somehow. Works
     # when running cargo test impurely on a (NixOS|Debian) machine.
     "--skip=ffi::test_gethostbyname2_r"
+
+    # Relies on /etc/services to be present?
+    "--skip=handlers::test::test_handle_getservbyname_name"
+    "--skip=handlers::test::test_handle_getservbyname_name_proto"
+    "--skip=handlers::test::test_handle_getservbyport_port"
+    "--skip=handlers::test::test_handle_getservbyport_port_proto"
+    "--skip=handlers::test::test_handle_getservbyport_port_proto_aliases"
   ];
 
   meta = with lib; {
