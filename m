From: "Jonathan Ringer" <jringer@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cudaPackages: getPackages init
Date: Wed, 17 Jan 2024 19:57:29 +0000
Message-ID: <281616.patch.4f4ec1b8303f@nixpkgs.nixlore.dev>
In-Reply-To: <281616@nixpkgs.nixlore.dev>
References: <281616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281616/commits/4f4ec1b8303fad4a5ded21dcb398f3ce23563bc3
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/cuda-packages.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index f20a36152203..5b7ee878e794 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -51,6 +51,13 @@ let
         cudaOlder = strings.versionOlder cudaVersion;
         cudaAtLeast = strings.versionAtLeast cudaVersion;
 
+        # Allow for cuda packages to attempt to grab packages if they exist.
+        # This is useful when using old Cuda package sets which may not have certain packages available.
+        # For example:
+        # cudaPackages_10_0.getPackages [ "cuda_cudart" ] -> [ ]
+        # cudaPackages_12_0.getPackages [ "cuda_cudart" ] -> [ <drv:...> ]
+        getPackages = attrs: lib.attrValues (lib.filterAttrs (name: _: builtins.elem name attrs) final);
+
         # Maintain a reference to the final cudaPackages.
         # Without this, if we use `final.callPackage` and a package accepts `cudaPackages` as an argument,
         # it's provided with `cudaPackages` from the top-level scope, which is not what we want. We want to
