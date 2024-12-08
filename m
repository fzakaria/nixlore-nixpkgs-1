From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python312Packages.jaxlib: use jaxlib-bin by default
Date: Sun, 08 Dec 2024 09:34:02 +0000
Message-ID: <363130.patch.3dbc7c385c64@nixpkgs.nixlore.dev>
In-Reply-To: <363130@nixpkgs.nixlore.dev>
References: <363130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363130/commits/3dbc7c385c64c6854658d81fa38ee540d36f6c19
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to bazel, it is difficult to source build with our current
resources.
---
 pkgs/top-level/python-packages.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1056a924484e..09b548c199a2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6572,8 +6572,7 @@ self: super: with self; {
     IOKit = pkgs.darwin.apple_sdk_11_0.IOKit;
   };
 
-  # Use the -bin on macOS since the source build doesn't support it (see #323154)
-  jaxlib = if jaxlib-build.meta.unsupported then jaxlib-bin else jaxlib-build;
+  jaxlib = jaxlib-bin;
 
   jaxlibWithCuda = self.jaxlib.override {
     cudaSupport = true;
