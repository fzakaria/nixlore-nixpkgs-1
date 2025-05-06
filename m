From: "supinie" <86788874+supinie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] servo: aarch64 use system allocator
Date: Tue, 06 May 2025 09:25:42 +0000
Message-ID: <404597.patch.f9e97cc9beb5@nixpkgs.nixlore.dev>
In-Reply-To: <404597@nixpkgs.nixlore.dev>
References: <404597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404597/commits/f9e97cc9beb5fc1ec80684705979f5fb9d612eea
X-GitHub-Login: supinie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

specifies component for feature
---
 pkgs/by-name/se/servo/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
index a22a0bf5ae54..667369b201d3 100644
--- a/pkgs/by-name/se/servo/package.nix
+++ b/pkgs/by-name/se/servo/package.nix
@@ -132,6 +132,11 @@ rustPlatform.buildRustPackage {
       apple-sdk_14
     ];
 
+  # Builds with additional features for aarch64, see https://github.com/servo/servo/issues/36819
+  buildFeatures = lib.optionals stdenv.hostPlatform.isAarch64 [
+    "servo_allocator/use-system-allocator"
+  ];
+
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-I${lib.getInclude stdenv.cc.libcxx}/include/c++/v1";
 
   # copy resources into `$out` to be used during runtime
