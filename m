From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rPackages.torch: use binary
Date: Sun, 21 Jul 2024 20:00:24 +0000
Message-ID: <328980.patch.291f72c55aef@nixpkgs.nixlore.dev>
In-Reply-To: <328980@nixpkgs.nixlore.dev>
References: <328980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328980/commits/291f72c55aeffc663d7d49626e10fd6970696b84
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 678604f04af2..8937f8ce4a52 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1803,10 +1803,23 @@ let
       '';
     });
 
-    torch = old.torch.overrideAttrs (attrs: {
-      preConfigure = ''
-        patchShebangs configure
-      '';
+    torch = let
+      # Sets the correct string to download either the binary for
+      # the cpu version of the torch package, or the
+      # the cuda-enabled version.
+      # To use gpu acceleration, set `config.cudaSupport = true;`
+      # when importing nixpkgs in your shell
+       accel = if pkgs.config.cudaSupport then "cu118" else "cpu";
+
+       binary_sha = if pkgs.config.cudaSupport then
+         "sha256-a80sG89C0svZzkjNRpY0rTR2P1JdvKAbWDGIIghsv2Y=" else
+         "sha256-qUn8Rot6ME7iTvtNd52iw3ebqMnpLz7kwl/9GoPHD+I=";
+      in
+     old.torch.overrideAttrs (attrs: {
+      src = pkgs.fetchzip {
+       url = "https://torch-cdn.mlverse.org/packages/${accel}/0.13.0/src/contrib/torch_0.13.0_R_x86_64-pc-linux-gnu.tar.gz";
+       sha256 = binary_sha;
+      };
     });
 
     pak = old.pak.overrideAttrs (attrs: {
