From: "jee-mj" <28581723+jee-mj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] use ScreamingHawk's pull request and latest github commit
Date: Wed, 02 Oct 2024 02:43:45 +0000
Message-ID: <345820.patch.52fb168772e2@nixpkgs.nixlore.dev>
In-Reply-To: <345820@nixpkgs.nixlore.dev>
References: <345820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345820/commits/52fb168772e290e1270d9e473c3b00c206d7859f
X-GitHub-Login: jee-mj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/canarytail/package.nix | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ca/canarytail/package.nix b/pkgs/by-name/ca/canarytail/package.nix
index 4d77d4b4e531..1fc5d0265471 100644
--- a/pkgs/by-name/ca/canarytail/package.nix
+++ b/pkgs/by-name/ca/canarytail/package.nix
@@ -2,25 +2,35 @@
 , stdenv
 , buildGoModule
 , fetchFromGitHub
+, fetchpatch2
 , installShellFiles
 }:
 
 buildGoModule rec {
   pname = "canarytail";
-  version = "0.1.1";
+  version = "0.1.2+unstable-latest";
   outputs = [
     "out"
   ];
 
   src = fetchFromGitHub {
     owner = "canarytail";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-WA/jhdCOpEuKKHKXhZyhbYx82iD/F3jHT6SlWKDaQjc=";
+    repo = "client";
+    rev = "3e585105ab155e4a5229a9dd8664a0aff60deb7c";
+    hash = "sha256-WQJvOg1Ax3zujIRVMweYrI8tpGX4PB7nmUzXZNe3V0U=";
   };
 
+  patches = [
+    # Update go mod crypto
+    # https://github.com/canarytail/client/pull/22
+    (fetchpatch2 {
+      url = "https://github.com/canarytail/client/commit/0871ad14489c0b96d5cd3d980fb0028f8026f2ee.patch?full_index=1";
+      hash = "sha256-uO4bSUTD3iBmZHGvhwFuOQDjFUElYSuIGICHvh+62eY=";
+    })
+  ];
+
   proxyVendor = true;
-  vendorHash = "sha256-u3xaiDcFE4Eh1kNClMHI18+j3KW9CkE5W5f9tIe8xtc=";
+  vendorHash = "sha256-5oxCi0A3yatnVdV1Nx7KBUgPbvB41VmjMgiqLpNl+oI=";
 
   ldflags = [ "-s" "-w" "-X main.Version=v${version}" ];
 
