From: "usertam" <code@usertam.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firecracker: 1.10.1 -> 1.11.0
Date: Fri, 21 Mar 2025 14:17:03 +0000
Message-ID: <391876.patch.2526994708fb@nixpkgs.nixlore.dev>
In-Reply-To: <391876@nixpkgs.nixlore.dev>
References: <391876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391876/commits/2526994708fb0a2e23020277bb0d518ce548af2f
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firecracker/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fi/firecracker/package.nix b/pkgs/by-name/fi/firecracker/package.nix
index 293c9057a15c..81592a39f5ff 100644
--- a/pkgs/by-name/fi/firecracker/package.nix
+++ b/pkgs/by-name/fi/firecracker/package.nix
@@ -4,23 +4,24 @@
   fetchFromGitHub,
   cmake,
   gcc,
+  libseccomp,
   rust-bindgen,
   rustPlatform,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "firecracker";
-  version = "1.10.1";
+  version = "1.11.0";
 
   src = fetchFromGitHub {
     owner = "firecracker-microvm";
     repo = "firecracker";
     rev = "v${version}";
-    hash = "sha256-kLQPAHbj8Q425Z5zdwofyHz+sd3bf7zGmcMjKn9yTKc=";
+    hash = "sha256-Iqhj4BteFTBhhgQmyJVNdRHrXd/kaMRbOJ3eRKilYpw=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-TnEPNTeeX1KP+9HLD/oGF0sZGcXDHpc1Q1wCWw3L6mU=";
+  cargoHash = "sha256-G6PtJb0Qh7TOq5PcfoYvkY4LEwRj63RbDdxYbzqVxkc=";
 
   # For aws-lc-sys@0.22.0: use external bindgen.
   AWS_LC_SYS_EXTERNAL_BINDGEN = "true";
@@ -35,6 +36,8 @@ rustPlatform.buildRustPackage rec {
       --replace-warn '(len > INT_MAX - 1)' '(len < 0 || len > INT_MAX - 1)'
   '';
 
+  buildInputs = [ libseccomp ];
+
   nativeBuildInputs = [
     cmake
     gcc
